import 'package:flutter/material.dart';
import 'login_screen.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});
  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _modeSombre = false;
  bool _notifications = true;
  bool _modeEcoute = true;
  String _langue = 'Francais';
  String _reseau = 'AYIDO_HOME';
  bool _esp32Connecte = true;
  double _batterie = 0.87;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1A35E8),
        foregroundColor: Colors.white,
        title: const Text('Parametres', style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildProfil(),
            const SizedBox(height: 20),
            _buildSection('SYSTEME', [
              _buildItemStatut(
                Icons.signal_cellular_alt_rounded,
                'Etat connexion ESP32',
                _esp32Connecte ? 'Connecte' : 'Deconnecte',
                const Color(0xFF00B894),
                _esp32Connecte,
              ),
              _buildItemNavigation(
                Icons.wifi_rounded,
                'Configuration Wi-Fi',
                'Reseau : $_reseau',
                () => _showWifiDialog(),
              ),
              _buildItemBatterie(),
            ]),
            const SizedBox(height: 16),
            _buildSection('ASSISTANT VOCAL', [
              _buildItemNavigation(
                Icons.language_rounded,
                'Langue active',
                'FR $_langue',
                () => _showLangueDialog(),
              ),
              _buildItemSwitch(
                Icons.mic_rounded,
                'Mode d ecoute',
                'Mot-cle active',
                _modeEcoute,
                (v) => setState(() => _modeEcoute = v),
              ),
            ]),
            const SizedBox(height: 16),
            _buildSection('PREFERENCES', [
              _buildItemSwitch(
                Icons.dark_mode_rounded,
                'Mode sombre',
                _modeSombre ? 'Active' : 'Desactive',
                _modeSombre,
                (v) => setState(() => _modeSombre = v),
              ),
              _buildItemSwitch(
                Icons.notifications_rounded,
                'Notifications',
                _notifications ? 'Activees' : 'Desactivees',
                _notifications,
                (v) => setState(() => _notifications = v),
              ),
            ]),
            const SizedBox(height: 16),
            _buildSection('A PROPOS', [
              _buildItemInfo(Icons.info_outline_rounded, 'Version', '1.0.0'),
              _buildItemNavigation(Icons.description_rounded, 'Documentation', 'Activees', () {}),
              _buildItemNavigation(Icons.help_outline_rounded, 'Aide & Support', '', () {}),
              _buildItemNavigation(Icons.people_rounded, 'Credits', 'Kevin BADA & Ozias KOUDOHA', () {}),
            ]),
            const SizedBox(height: 24),
            _buildDeconnexion(context),
            const SizedBox(height: 40),
          ],
        ),
      ),
      bottomNavigationBar: _buildBottomNav(context),
    );
  }

  Widget _buildProfil() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF1A35E8), Color(0xFF6C5CE7)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        children: [
          Container(
            width: 56, height: 56,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.person_rounded, color: Colors.white, size: 32),
          ),
          const SizedBox(width: 16),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Kevin BADA',
                    style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
                Text('kevtic1@gmail.com',
                    style: TextStyle(fontSize: 13, color: Colors.white70)),
              ],
            ),
          ),
          Container(
            width: 36, height: 36,
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.2),
              borderRadius: BorderRadius.circular(10),
            ),
            child: const Icon(Icons.edit_rounded, color: Colors.white, size: 18),
          ),
        ],
      ),
    );
  }

  Widget _buildSection(String titre, List<Widget> items) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(left: 4, bottom: 8),
          child: Text(titre,
              style: const TextStyle(fontSize: 11, fontWeight: FontWeight.bold, color: Colors.grey, letterSpacing: 1)),
        ),
        Container(
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(16),
          ),
          child: Column(
            children: items.asMap().entries.map((e) {
              final isLast = e.key == items.length - 1;
              return Column(
                children: [
                  e.value,
                  if (!isLast) const Divider(height: 1, indent: 16, endIndent: 16),
                ],
              );
            }).toList(),
          ),
        ),
      ],
    );
  }

  Widget _buildItemSwitch(IconData icon, String titre, String sousTitre, bool valeur, Function(bool) onChange) {
    return ListTile(
      leading: Container(
        width: 36, height: 36,
        decoration: BoxDecoration(
          color: const Color(0xFF1A35E8).withOpacity(0.1),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, color: const Color(0xFF1A35E8), size: 18),
      ),
      title: Text(titre, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Color(0xFF1A1A2E))),
      subtitle: Text(sousTitre, style: const TextStyle(fontSize: 12, color: Colors.grey)),
      trailing: Switch(value: valeur, onChanged: onChange, activeColor: const Color(0xFF1A35E8)),
    );
  }

  Widget _buildItemNavigation(IconData icon, String titre, String sousTitre, VoidCallback onTap) {
    return ListTile(
      onTap: onTap,
      leading: Container(
        width: 36, height: 36,
        decoration: BoxDecoration(
          color: const Color(0xFF1A35E8).withOpacity(0.1),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, color: const Color(0xFF1A35E8), size: 18),
      ),
      title: Text(titre, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Color(0xFF1A1A2E))),
      subtitle: sousTitre.isNotEmpty ? Text(sousTitre, style: const TextStyle(fontSize: 12, color: Colors.grey)) : null,
      trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 14, color: Colors.grey),
    );
  }

  Widget _buildItemStatut(IconData icon, String titre, String sousTitre, Color couleur, bool connecte) {
    return ListTile(
      leading: Container(
        width: 36, height: 36,
        decoration: BoxDecoration(
          color: couleur.withOpacity(0.1),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, color: couleur, size: 18),
      ),
      title: Text(titre, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Color(0xFF1A1A2E))),
      subtitle: Text(sousTitre, style: TextStyle(fontSize: 12, color: couleur)),
      trailing: Container(
        width: 10, height: 10,
        decoration: BoxDecoration(color: couleur, shape: BoxShape.circle),
      ),
    );
  }

  Widget _buildItemInfo(IconData icon, String titre, String valeur) {
    return ListTile(
      leading: Container(
        width: 36, height: 36,
        decoration: BoxDecoration(
          color: const Color(0xFF1A35E8).withOpacity(0.1),
          borderRadius: BorderRadius.circular(10),
        ),
        child: Icon(icon, color: const Color(0xFF1A35E8), size: 18),
      ),
      title: Text(titre, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Color(0xFF1A1A2E))),
      trailing: Text(valeur, style: const TextStyle(fontSize: 13, color: Colors.grey)),
    );
  }

  Widget _buildItemBatterie() {
    return ListTile(
      leading: Container(
        width: 36, height: 36,
        decoration: BoxDecoration(
          color: const Color(0xFF00B894).withOpacity(0.1),
          borderRadius: BorderRadius.circular(10),
        ),
        child: const Icon(Icons.battery_charging_full_rounded, color: Color(0xFF00B894), size: 18),
      ),
      title: const Text('Batterie de secours',
          style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Color(0xFF1A1A2E))),
      subtitle: Text('Charge : ${(_batterie * 100).toInt()}%',
          style: const TextStyle(fontSize: 12, color: Colors.grey)),
      trailing: SizedBox(
        width: 80,
        child: LinearProgressIndicator(
          value: _batterie,
          backgroundColor: Colors.grey.shade200,
          color: const Color(0xFF00B894),
          minHeight: 8,
          borderRadius: BorderRadius.circular(4),
        ),
      ),
    );
  }

  Widget _buildDeconnexion(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      height: 52,
      child: OutlinedButton.icon(
        onPressed: () {
          Navigator.pushAndRemoveUntil(
            context,
            MaterialPageRoute(builder: (_) => const LoginScreen()),
            (route) => false,
          );
        },
        icon: const Icon(Icons.logout_rounded, color: Colors.red),
        label: const Text('Se deconnecter',
            style: TextStyle(color: Colors.red, fontWeight: FontWeight.bold, fontSize: 15)),
        style: OutlinedButton.styleFrom(
          side: const BorderSide(color: Colors.red),
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
        ),
      ),
    );
  }

  void _showWifiDialog() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Configuration Wi-Fi'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              decoration: InputDecoration(
                labelText: 'Nom du reseau',
                hintText: _reseau,
                border: const OutlineInputBorder(),
              ),
            ),
            const SizedBox(height: 12),
            const TextField(
              obscureText: true,
              decoration: InputDecoration(
                labelText: 'Mot de passe',
                border: OutlineInputBorder(),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(onPressed: () => Navigator.pop(context), child: const Text('Annuler')),
          ElevatedButton(
            onPressed: () => Navigator.pop(context),
            style: ElevatedButton.styleFrom(backgroundColor: const Color(0xFF1A35E8)),
            child: const Text('Connecter', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  void _showLangueDialog() {
    showDialog(
      context: context,
      builder: (_) => AlertDialog(
        title: const Text('Choisir la langue'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: ['Francais', 'Fongbe'].map((l) {
            return ListTile(
              title: Text(l),
              leading: Radio<String>(
                value: l,
                groupValue: _langue,
                activeColor: const Color(0xFF1A35E8),
                onChanged: (v) {
                  setState(() => _langue = v!);
                  Navigator.pop(context);
                },
              ),
            );
          }).toList(),
        ),
      ),
    );
  }

  Widget _buildBottomNav(BuildContext context) {
    return BottomAppBar(
      shape: const CircularNotchedRectangle(),
      notchMargin: 8,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _navItem(Icons.home_rounded, 'Accueil', () => Navigator.pop(context)),
          _navItem(Icons.door_back_door_outlined, 'Pieces', () {}),
          const SizedBox(width: 40),
          _navItem(Icons.bolt_rounded, 'Scenarios', () {}),
          _navItem(Icons.settings_outlined, 'Reglages', () {}, active: true),
        ],
      ),
    );
  }

  Widget _navItem(IconData icon, String label, VoidCallback onTap, {bool active = false}) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: active ? const Color(0xFF1A35E8) : Colors.grey, size: 24),
          Text(label, style: TextStyle(fontSize: 10, color: active ? const Color(0xFF1A35E8) : Colors.grey)),
        ],
      ),
    );
  }
}
