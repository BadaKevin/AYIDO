import 'package:flutter/material.dart';
import 'assistant_screen.dart';
import 'rooms_screen.dart';
import 'scenarios_screen.dart';
import 'settings_screen.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _currentIndex = 0;
  bool _modeNuit = true;
  bool _modeAbsence = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.all(20),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(),
              const SizedBox(height: 20),
              _buildStats(),
              const SizedBox(height: 20),
              _buildAssistantCard(),
              const SizedBox(height: 24),
              _buildControleRapide(),
              const SizedBox(height: 24),
              _buildScenarios(),
              const SizedBox(height: 100),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => AssistantScreen())),
        backgroundColor: const Color(0xFF6C5CE7),
        child: const Icon(Icons.mic_rounded, color: Colors.white, size: 28),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: _buildBottomNav(),
    );
  }

  Widget _buildHeader() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Bon retour,', style: TextStyle(fontSize: 14, color: Colors.grey)),
            Text('Kevin', style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold, color: Color(0xFF1A1A2E))),
          ],
        ),
        Row(
          children: [
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: const Color(0xFF00B894).withOpacity(0.1),
                borderRadius: BorderRadius.circular(20),
              ),
              child: const Row(
                children: [
                  Icon(Icons.circle, size: 8, color: Color(0xFF00B894)),
                  SizedBox(width: 6),
                  Text('En ligne', style: TextStyle(fontSize: 12, color: Color(0xFF00B894), fontWeight: FontWeight.w600)),
                ],
              ),
            ),
            const SizedBox(width: 12),
            const Icon(Icons.notifications_outlined, size: 28, color: Color(0xFF1A1A2E)),
          ],
        ),
      ],
    );
  }

  Widget _buildStats() {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _statItem('6', 'Actifs', const Color(0xFF1A35E8)),
          Container(width: 1, height: 40, color: Colors.grey.shade200),
          _statItem('6', 'Pieces', const Color(0xFF00B894)),
          Container(width: 1, height: 40, color: Colors.grey.shade200),
          _statItem('3', 'Scenarios', const Color(0xFFE17055)),
        ],
      ),
    );
  }

  Widget _statItem(String value, String label, Color color) {
    return Column(
      children: [
        Text(value, style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold, color: color)),
        const SizedBox(height: 4),
        Text(label, style: const TextStyle(fontSize: 12, color: Colors.grey)),
      ],
    );
  }
  Widget _buildAssistantCard() {
    return GestureDetector(
      onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => AssistantScreen())),
      child: Container(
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
              child: const Icon(Icons.mic_rounded, color: Colors.white, size: 28),
            ),
            const SizedBox(width: 16),
            const Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text('Hey AYIDO', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Colors.white)),
                  Text('ou appuyez pour parler', style: TextStyle(fontSize: 13, color: Colors.white70)),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildControleRapide() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            const Text('Controle rapide', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF1A1A2E))),
            GestureDetector(
              onTap: () => Navigator.push(context, MaterialPageRoute(builder: (_) => RoomsScreen())),
              child: const Text('Tout voir', style: TextStyle(fontSize: 13, color: Color(0xFF1A35E8), fontWeight: FontWeight.w600)),
            ),
          ],
        ),
        const SizedBox(height: 16),
        SizedBox(
          height: 160,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: [
              _roomCard('Chambre 1', Icons.bed_rounded, 2),
              const SizedBox(width: 12),
              _roomCard('Chambre 2', Icons.bed_rounded, 2),
              const SizedBox(width: 12),
              _roomCard('Salon', Icons.weekend_rounded, 2),
              const SizedBox(width: 12),
              _roomCard('Terrasse', Icons.park_rounded, 1),
            ],
          ),
        ),
      ],
    );
  }

  Widget _roomCard(String name, IconData icon, int actifs) {
    return Container(
      width: 150,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, color: const Color(0xFF1A35E8), size: 28),
          const SizedBox(height: 8),
          Text(name, style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold, color: Color(0xFF1A1A2E))),
          Text('$actifs actifs', style: const TextStyle(fontSize: 11, color: Color(0xFF00B894))),
          const Spacer(),
          SizedBox(
            width: double.infinity,
            child: ElevatedButton(
              onPressed: () => Navigator.push(context, MaterialPageRoute(builder: (_) => RoomsScreen())),
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF1A35E8),
                foregroundColor: Colors.white,
                padding: const EdgeInsets.symmetric(vertical: 6),
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(8)),
                minimumSize: const Size(0, 30),
              ),
              child: const Text('Controler', style: TextStyle(fontSize: 11)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildScenarios() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Scenarios', style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold, color: Color(0xFF1A1A2E))),
        const SizedBox(height: 16),
        _scenarioItem('Mode Nuit', 'Actif a 22h00', Icons.bedtime_rounded, const Color(0xFF6C5CE7), _modeNuit, (v) => setState(() => _modeNuit = v)),
        const SizedBox(height: 12),
        _scenarioItem('Mode Absence', 'Simulation presence', Icons.home_outlined, const Color(0xFF00B894), _modeAbsence, (v) => setState(() => _modeAbsence = v)),
      ],
    );
  }

  Widget _scenarioItem(String title, String subtitle, IconData icon, Color color, bool value, Function(bool) onChanged) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Container(
            width: 48, height: 48,
            decoration: BoxDecoration(color: color.withOpacity(0.1), borderRadius: BorderRadius.circular(12)),
            child: Icon(icon, color: color, size: 24),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: const TextStyle(fontSize: 15, fontWeight: FontWeight.bold, color: Color(0xFF1A1A2E))),
                Text(subtitle, style: const TextStyle(fontSize: 12, color: Colors.grey)),
              ],
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeColor: const Color(0xFF1A35E8),
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNav() {
    return BottomAppBar(
      shape: const CircularNotchedRectangle(),
      notchMargin: 8,
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _navItem(Icons.home_rounded, 'Accueil', 0),
          _navItem(Icons.door_back_door_outlined, 'Pieces', 1),
          const SizedBox(width: 40),
          _navItem(Icons.bolt_rounded, 'Scenarios', 3),
          _navItem(Icons.settings_outlined, 'Reglages', 4),
        ],
      ),
    );
  }

  Widget _navItem(IconData icon, String label, int index) {
    final isActive = _currentIndex == index;
    return GestureDetector(
      onTap: () {
        setState(() => _currentIndex = index);
        if (index == 1) Navigator.push(context, MaterialPageRoute(builder: (_) => RoomsScreen()));
        if (index == 3) Navigator.push(context, MaterialPageRoute(builder: (_) => ScenariosScreen()));
        if (index == 4) Navigator.push(context, MaterialPageRoute(builder: (_) => SettingsScreen()));
      },
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: isActive ? const Color(0xFF1A35E8) : Colors.grey, size: 24),
          Text(label, style: TextStyle(fontSize: 10, color: isActive ? const Color(0xFF1A35E8) : Colors.grey)),
        ],
      ),
    );
  }
}
