import 'package:flutter/material.dart';

class RoomsScreen extends StatefulWidget {
  const RoomsScreen({super.key});
  @override
  State<RoomsScreen> createState() => _RoomsScreenState();
}

class _RoomsScreenState extends State<RoomsScreen> {
  final List<Map<String, dynamic>> _pieces = [
    {
      'nom': 'Chambre 1',
      'icon': Icons.bed_rounded,
      'equipements': [
        {'nom': 'Lumiere principale', 'type': 'lumiere', 'etat': true, 'valeur': 80},
        {'nom': 'Ventilateur', 'type': 'ventilateur', 'etat': false, 'valeur': 1},
      ],
    },
    {
      'nom': 'Chambre 2',
      'icon': Icons.bed_rounded,
      'equipements': [
        {'nom': 'Lumiere principale', 'type': 'lumiere', 'etat': true, 'valeur': 60},
        {'nom': 'Ventilateur', 'type': 'ventilateur', 'etat': true, 'valeur': 2},
      ],
    },
    {
      'nom': 'Salon',
      'icon': Icons.weekend_rounded,
      'equipements': [
        {'nom': 'Lumiere principale', 'type': 'lumiere', 'etat': true, 'valeur': 100},
        {'nom': 'Ventilateur', 'type': 'ventilateur', 'etat': true, 'valeur': 1},
        {'nom': 'Prise salon', 'type': 'prise', 'etat': false, 'valeur': 0},
      ],
    },
    {
      'nom': 'Cuisine',
      'icon': Icons.kitchen_rounded,
      'equipements': [
        {'nom': 'Lumiere cuisine', 'type': 'lumiere', 'etat': false, 'valeur': 100},
        {'nom': 'Prise cuisine', 'type': 'prise', 'etat': true, 'valeur': 0},
      ],
    },
    {
      'nom': 'Douche',
      'icon': Icons.shower_rounded,
      'equipements': [
        {'nom': 'Lumiere douche', 'type': 'lumiere', 'etat': false, 'valeur': 100},
      ],
    },
    {
      'nom': 'Terrasse',
      'icon': Icons.park_rounded,
      'equipements': [
        {'nom': 'Lumiere terrasse', 'type': 'lumiere', 'etat': false, 'valeur': 100},
      ],
    },
  ];

  String? _pieceSelectionnee;

  int _countActifs(List equipements) {
    return equipements.where((e) => e['etat'] == true).length;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1A35E8),
        foregroundColor: Colors.white,
        title: const Text('Pieces', style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
        actions: [
          Padding(
            padding: const EdgeInsets.only(right: 16),
            child: Center(
              child: Text(
                '${_pieces.length} pieces  ${_pieces.fold(0, (sum, p) => sum + (p['equipements'] as List).length)} equipements',
                style: const TextStyle(fontSize: 12, color: Colors.white70),
              ),
            ),
          ),
        ],
      ),
      body: _pieceSelectionnee == null
          ? _buildListePieces()
          : _buildDetailPiece(),
      bottomNavigationBar: _buildBottomNav(context),
    );
  }

  Widget _buildListePieces() {
    return ListView.builder(
      padding: const EdgeInsets.all(16),
      itemCount: _pieces.length,
      itemBuilder: (context, index) {
        final piece = _pieces[index];
        final equipements = piece['equipements'] as List;
        final actifs = _countActifs(equipements);
        return GestureDetector(
          onTap: () => setState(() => _pieceSelectionnee = piece['nom']),
          child: Container(
            margin: const EdgeInsets.only(bottom: 12),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(16),
            ),
            child: Row(
              children: [
                Container(
                  width: 48, height: 48,
                  decoration: BoxDecoration(
                    color: const Color(0xFF1A35E8).withOpacity(0.1),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Icon(piece['icon'], color: const Color(0xFF1A35E8), size: 24),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(piece['nom'],
                          style: const TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF1A1A2E))),
                      Text('${equipements.length} equipements  $actifs actifs',
                          style: TextStyle(fontSize: 12, color: actifs > 0 ? const Color(0xFF00B894) : Colors.grey)),
                    ],
                  ),
                ),
                Row(
                  children: equipements.take(3).map<Widget>((e) {
                    return Container(
                      margin: const EdgeInsets.only(left: 6),
                      child: Icon(
                        e['type'] == 'lumiere'
                            ? Icons.lightbulb_rounded
                            : e['type'] == 'ventilateur'
                                ? Icons.mode_fan_off_rounded
                                : Icons.electrical_services_rounded,
                        size: 18,
                        color: e['etat'] ? const Color(0xFF1A35E8) : Colors.grey.shade300,
                      ),
                    );
                  }).toList(),
                ),
                const SizedBox(width: 8),
                const Icon(Icons.arrow_forward_ios_rounded, size: 14, color: Colors.grey),
              ],
            ),
          ),
        );
      },
    );
  }

  Widget _buildDetailPiece() {
    final piece = _pieces.firstWhere((p) => p['nom'] == _pieceSelectionnee);
    final equipements = piece['equipements'] as List;
    final actifs = _countActifs(equipements);

    return Column(
      children: [
        Container(
          padding: const EdgeInsets.all(16),
          color: Colors.white,
          child: Row(
            children: [
              GestureDetector(
                onTap: () => setState(() => _pieceSelectionnee = null),
                child: const Icon(Icons.arrow_back_ios_rounded, color: Color(0xFF1A35E8)),
              ),
              const SizedBox(width: 12),
              Icon(piece['icon'], color: const Color(0xFF1A35E8), size: 24),
              const SizedBox(width: 8),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(piece['nom'],
                        style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF1A1A2E))),
                    Text('$actifs equipements actifs',
                        style: const TextStyle(fontSize: 12, color: Color(0xFF00B894))),
                  ],
                ),
              ),
              Row(
                children: [
                  _actionBtn('Tout ON', const Color(0xFF1A35E8), () {
                    setState(() {
                      for (var e in equipements) e['etat'] = true;
                    });
                  }),
                  const SizedBox(width: 8),
                  _actionBtn('Tout OFF', Colors.grey, () {
                    setState(() {
                      for (var e in equipements) e['etat'] = false;
                    });
                  }),
                ],
              ),
            ],
          ),
        ),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: equipements.length,
            itemBuilder: (context, index) {
              final eq = equipements[index];
              return _buildEquipementCard(eq, index, equipements);
            },
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(16),
          child: SizedBox(
            width: double.infinity,
            height: 50,
            child: OutlinedButton.icon(
              onPressed: () {},
              icon: const Icon(Icons.add_rounded, color: Color(0xFF1A35E8)),
              label: const Text('Ajouter un equipement',
                  style: TextStyle(color: Color(0xFF1A35E8), fontWeight: FontWeight.w600)),
              style: OutlinedButton.styleFrom(
                side: const BorderSide(color: Color(0xFF1A35E8)),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildEquipementCard(Map eq, int index, List equipements) {
    final isLumiere = eq['type'] == 'lumiere';
    final isVentilateur = eq['type'] == 'ventilateur';

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        children: [
          Row(
            children: [
              Container(
                width: 44, height: 44,
                decoration: BoxDecoration(
                  color: eq['etat']
                      ? const Color(0xFF1A35E8).withOpacity(0.1)
                      : Colors.grey.shade100,
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Icon(
                  isLumiere
                      ? Icons.lightbulb_rounded
                      : isVentilateur
                          ? Icons.mode_fan_off_rounded
                          : Icons.electrical_services_rounded,
                  color: eq['etat'] ? const Color(0xFF1A35E8) : Colors.grey,
                  size: 22,
                ),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(eq['nom'],
                        style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Color(0xFF1A1A2E))),
                    Text(
                      eq['etat']
                          ? isLumiere
                              ? 'Allumee - ${eq['valeur']}%'
                              : isVentilateur
                                  ? 'Vitesse ${eq['valeur']}'
                                  : 'Active'
                          : 'Eteint',
                      style: TextStyle(
                          fontSize: 12,
                          color: eq['etat'] ? const Color(0xFF00B894) : Colors.grey),
                    ),
                  ],
                ),
              ),
              Switch(
                value: eq['etat'],
                onChanged: (v) => setState(() => eq['etat'] = v),
                activeColor: const Color(0xFF1A35E8),
              ),
            ],
          ),
          if (eq['etat'] && isLumiere) ...[
            const SizedBox(height: 12),
            Row(
              children: [
                const Text('Intensite', style: TextStyle(fontSize: 12, color: Colors.grey)),
                Expanded(
                  child: Slider(
                    value: eq['valeur'].toDouble(),
                    min: 0, max: 100,
                    activeColor: const Color(0xFF1A35E8),
                    onChanged: (v) => setState(() => eq['valeur'] = v.toInt()),
                  ),
                ),
                Text('${eq['valeur']}%', style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold)),
              ],
            ),
          ],
          if (eq['etat'] && isVentilateur) ...[
            const SizedBox(height: 12),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [1, 2, 3].map((v) {
                return GestureDetector(
                  onTap: () => setState(() => eq['valeur'] = v),
                  child: Container(
                    margin: const EdgeInsets.symmetric(horizontal: 6),
                    width: 44, height: 36,
                    decoration: BoxDecoration(
                      color: eq['valeur'] == v ? const Color(0xFF1A35E8) : Colors.grey.shade100,
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Center(
                      child: Text('$v',
                          style: TextStyle(
                              fontWeight: FontWeight.bold,
                              color: eq['valeur'] == v ? Colors.white : Colors.grey)),
                    ),
                  ),
                );
              }).toList(),
            ),
          ],
        ],
      ),
    );
  }

  Widget _actionBtn(String label, Color color, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
        decoration: BoxDecoration(
          color: color.withOpacity(0.1),
          borderRadius: BorderRadius.circular(8),
          border: Border.all(color: color.withOpacity(0.3)),
        ),
        child: Text(label, style: TextStyle(fontSize: 12, color: color, fontWeight: FontWeight.bold)),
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
          _navItem(Icons.door_back_door_outlined, 'Pieces', () {}, active: true),
          const SizedBox(width: 40),
          _navItem(Icons.bolt_rounded, 'Scenarios', () {}),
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
