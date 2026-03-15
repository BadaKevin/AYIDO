import 'package:flutter/material.dart';

class ScenariosScreen extends StatefulWidget {
  const ScenariosScreen({super.key});
  @override
  State<ScenariosScreen> createState() => _ScenariosScreenState();
}

class _ScenariosScreenState extends State<ScenariosScreen> {
  String _filtre = 'Tous';

  final List<Map<String, dynamic>> _scenarios = [
    {
      'nom': 'Mode Nuit',
      'description': 'Actif automatiquement a 22h00',
      'icon': Icons.bedtime_rounded,
      'couleur': const Color(0xFF6C5CE7),
      'actif': true,
      'actions': [
        'Eteint toutes les lumieres sauf veilleuses',
        'Reduit l intensite des chambres a 20%',
        'Arrete tous les ventilateurs',
      ],
    },
    {
      'nom': 'Mode Absence',
      'description': 'Simulation de presence',
      'icon': Icons.home_outlined,
      'couleur': const Color(0xFF00B894),
      'actif': true,
      'actions': [
        'Allumage aleatoire des lumieres',
        'Simulation de presence realiste',
        'Economie d energie optimisee',
      ],
    },
    {
      'nom': 'Reveil',
      'description': 'Lumiere progressive a 07h00',
      'icon': Icons.wb_sunny_rounded,
      'couleur': const Color(0xFFE17055),
      'actif': false,
      'actions': [
        'Augmentation progressive de la lumiere',
        'Reveil en douceur naturelle',
        'Programmable par jour de semaine',
      ],
    },
    {
      'nom': 'Mode Cinema',
      'description': 'Ambiance salle de cinema',
      'icon': Icons.movie_rounded,
      'couleur': const Color(0xFF1A35E8),
      'actif': false,
      'actions': [
        'Eteint toutes les lumieres du salon',
        'Veilleuse salon a 10%',
        'Climatisation activee',
      ],
    },
    {
      'nom': 'Mode Securite',
      'description': 'Surveillance automatique',
      'icon': Icons.security_rounded,
      'couleur': const Color(0xFFE17055),
      'actif': false,
      'actions': [
        'Lumieres exterieures allumees',
        'Notifications activees',
        'Simulation de presence',
      ],
    },
  ];

  List<Map<String, dynamic>> get _scenariosFiltres {
    if (_filtre == 'Actifs') return _scenarios.where((s) => s['actif'] == true).toList();
    if (_filtre == 'Inactifs') return _scenarios.where((s) => s['actif'] == false).toList();
    return _scenarios;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1A35E8),
        foregroundColor: Colors.white,
        title: const Text('Scenarios', style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            color: Colors.white,
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Automatisations intelligentes',
                    style: TextStyle(fontSize: 14, color: Colors.grey)),
                const SizedBox(height: 12),
                Row(
                  children: ['Actifs', 'Tous', 'Inactifs'].map((f) {
                    final isActive = _filtre == f;
                    return GestureDetector(
                      onTap: () => setState(() => _filtre = f),
                      child: Container(
                        margin: const EdgeInsets.only(right: 8),
                        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                        decoration: BoxDecoration(
                          color: isActive ? const Color(0xFF1A35E8) : Colors.grey.shade100,
                          borderRadius: BorderRadius.circular(20),
                        ),
                        child: Text(f,
                            style: TextStyle(
                                fontSize: 13,
                                fontWeight: FontWeight.w600,
                                color: isActive ? Colors.white : Colors.grey)),
                      ),
                    );
                  }).toList(),
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: _scenariosFiltres.length + 1,
              itemBuilder: (context, index) {
                if (index == _scenariosFiltres.length) {
                  return _buildSuggestion();
                }
                return _buildScenarioCard(_scenariosFiltres[index]);
              },
            ),
          ),
        ],
      ),
      bottomNavigationBar: _buildBottomNav(context),
    );
  }

  Widget _buildScenarioCard(Map<String, dynamic> scenario) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Theme(
        data: Theme.of(context).copyWith(dividerColor: Colors.transparent),
        child: ExpansionTile(
          leading: Container(
            width: 48, height: 48,
            decoration: BoxDecoration(
              color: (scenario['couleur'] as Color).withOpacity(0.1),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(scenario['icon'], color: scenario['couleur'], size: 24),
          ),
          title: Text(scenario['nom'],
              style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Color(0xFF1A1A2E))),
          subtitle: Text(scenario['description'],
              style: const TextStyle(fontSize: 12, color: Colors.grey)),
          trailing: Switch(
            value: scenario['actif'],
            onChanged: (v) => setState(() => scenario['actif'] = v),
            activeColor: const Color(0xFF1A35E8),
          ),
          children: [
            Padding(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Divider(),
                  const SizedBox(height: 8),
                  ...(scenario['actions'] as List<String>).map((action) => Padding(
                    padding: const EdgeInsets.only(bottom: 8),
                    child: Row(
                      children: [
                        Icon(Icons.check_circle_rounded,
                            size: 16, color: scenario['couleur']),
                        const SizedBox(width: 8),
                        Expanded(child: Text(action,
                            style: const TextStyle(fontSize: 13, color: Color(0xFF1A1A2E)))),
                      ],
                    ),
                  )),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildSuggestion() {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: const Color(0xFF1A35E8).withOpacity(0.05),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFF1A35E8).withOpacity(0.2)),
      ),
      child: Row(
        children: [
          const Icon(Icons.lightbulb_rounded, color: Color(0xFF1A35E8), size: 24),
          const SizedBox(width: 12),
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Mode Economie d energie',
                    style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Color(0xFF1A35E8))),
                Text('Optimise la consommation electrique',
                    style: TextStyle(fontSize: 12, color: Colors.grey)),
              ],
            ),
          ),
          TextButton(
            onPressed: () {},
            child: const Text('Creer', style: TextStyle(color: Color(0xFF1A35E8), fontWeight: FontWeight.bold)),
          ),
        ],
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
          _navItem(Icons.bolt_rounded, 'Scenarios', () {}, active: true),
          _navItem(Icons.settings_outlined, 'Reglages', () {}),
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
