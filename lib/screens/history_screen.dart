import 'package:flutter/material.dart';

class HistoryScreen extends StatefulWidget {
  const HistoryScreen({super.key});
  @override
  State<HistoryScreen> createState() => _HistoryScreenState();
}

class _HistoryScreenState extends State<HistoryScreen> {
  String _filtre = "Aujourd'hui";

  final Map<String, List<Map<String, dynamic>>> _historique = {
    "Aujourd'hui": [
      {
        'heure': '18:34',
        'type': 'vocal',
        'titre': 'Lumiere allumee',
        'detail': 'Salon  Via commande vocale',
        'commande': 'Allume la lumiere du salon',
        'icon': Icons.mic_rounded,
        'couleur': const Color(0xFF1A35E8),
      },
      {
        'heure': '17:15',
        'type': 'auto',
        'titre': 'Detection de mouvement',
        'detail': 'Couloir  Capteur PIR',
        'commande': '',
        'icon': Icons.sensors_rounded,
        'couleur': const Color(0xFF6C5CE7),
      },
      {
        'heure': '15:22',
        'type': 'manuel',
        'titre': 'Ventilateur eteint',
        'detail': 'Chambre 1  Via application',
        'commande': '',
        'icon': Icons.phone_android_rounded,
        'couleur': const Color(0xFF00B894),
      },
      {
        'heure': '22:00',
        'type': 'scenario',
        'titre': 'Mode Nuit active',
        'detail': 'Toute la maison  Automatique',
        'commande': 'Active le mode nuit',
        'icon': Icons.bolt_rounded,
        'couleur': const Color(0xFFE17055),
      },
    ],
    'Hier': [
      {
        'heure': '20:10',
        'type': 'vocal',
        'titre': 'Lumiere eteinte',
        'detail': 'Chambre 2  Via commande vocale',
        'commande': 'Eteins la lumiere chambre 2',
        'icon': Icons.mic_rounded,
        'couleur': const Color(0xFF1A35E8),
      },
      {
        'heure': '08:00',
        'type': 'scenario',
        'titre': 'Mode Reveil active',
        'detail': 'Chambre 1  Automatique',
        'commande': '',
        'icon': Icons.bolt_rounded,
        'couleur': const Color(0xFFE17055),
      },
    ],
    'Cette semaine': [
      {
        'heure': 'Lun 09:00',
        'type': 'manuel',
        'titre': 'Prise salon activee',
        'detail': 'Salon  Via application',
        'commande': '',
        'icon': Icons.phone_android_rounded,
        'couleur': const Color(0xFF00B894),
      },
    ],
  };

  String _labelType(String type) {
    switch (type) {
      case 'vocal': return 'Vocal';
      case 'auto': return 'Auto';
      case 'manuel': return 'Manuel';
      case 'scenario': return 'Scenario';
      default: return '';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1A35E8),
        foregroundColor: Colors.white,
        title: const Text('Historique', style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
      ),
      body: Column(
        children: [
          Container(
            color: Colors.white,
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 12),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text('Toutes vos interactions',
                    style: TextStyle(fontSize: 13, color: Colors.grey)),
                const SizedBox(height: 10),
                SingleChildScrollView(
                  scrollDirection: Axis.horizontal,
                  child: Row(
                    children: _historique.keys.map((f) {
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
                ),
              ],
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.all(16),
              itemCount: (_historique[_filtre] ?? []).length + 1,
              itemBuilder: (context, index) {
                final items = _historique[_filtre] ?? [];
                if (index == items.length) {
                  return Center(
                    child: TextButton(
                      onPressed: () {},
                      child: const Text('Charger plus d activites',
                          style: TextStyle(color: Color(0xFF1A35E8), fontWeight: FontWeight.w600)),
                    ),
                  );
                }
                final item = items[index];
                return Container(
                  margin: const EdgeInsets.only(bottom: 10),
                  padding: const EdgeInsets.all(14),
                  decoration: BoxDecoration(
                    color: Colors.white,
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: Row(
                    children: [
                      Container(
                        width: 42, height: 42,
                        decoration: BoxDecoration(
                          color: (item['couleur'] as Color).withOpacity(0.1),
                          borderRadius: BorderRadius.circular(12),
                        ),
                        child: Icon(item['icon'], color: item['couleur'], size: 20),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Row(
                              children: [
                                Text(item['titre'],
                                    style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Color(0xFF1A1A2E))),
                                const SizedBox(width: 8),
                                Container(
                                  padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 2),
                                  decoration: BoxDecoration(
                                    color: (item['couleur'] as Color).withOpacity(0.1),
                                    borderRadius: BorderRadius.circular(6),
                                  ),
                                  child: Text(_labelType(item['type']),
                                      style: TextStyle(fontSize: 10, color: item['couleur'], fontWeight: FontWeight.bold)),
                                ),
                              ],
                            ),
                            const SizedBox(height: 2),
                            Text(item['detail'], style: const TextStyle(fontSize: 12, color: Colors.grey)),
                            if ((item['commande'] as String).isNotEmpty) ...[
                              const SizedBox(height: 2),
                              Text('"${item['commande']}"',
                                  style: const TextStyle(fontSize: 11, color: Colors.grey, fontStyle: FontStyle.italic)),
                            ],
                          ],
                        ),
                      ),
                      Text(item['heure'],
                          style: const TextStyle(fontSize: 11, color: Colors.grey, fontWeight: FontWeight.w600)),
                    ],
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
