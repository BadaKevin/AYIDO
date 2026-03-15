import 'package:flutter/material.dart';

class AssistantScreen extends StatefulWidget {
  const AssistantScreen({super.key});
  @override
  State<AssistantScreen> createState() => _AssistantScreenState();
}

class _AssistantScreenState extends State<AssistantScreen>
    with TickerProviderStateMixin {
  String _langue = 'FR';
  String _etat = 'idle'; // idle, ecoute, traitement, succes, erreur
  String _commandeTexte = '';
  String _resultatTexte = '';
  late AnimationController _pulseController;
  late Animation<double> _pulseAnimation;

  final List<String> _exemples = [
    'Allume la lumiere du salon',
    'Eteins le ventilateur chambre 1',
    'Active le mode nuit',
    'Quel est l etat du salon ?',
  ];

  @override
  void initState() {
    super.initState();
    _pulseController = AnimationController(
      duration: const Duration(milliseconds: 1000),
      vsync: this,
    )..repeat(reverse: true);
    _pulseAnimation =
        Tween<double>(begin: 0.85, end: 1.0).animate(_pulseController);
  }

  @override
  void dispose() {
    _pulseController.dispose();
    super.dispose();
  }

  void _startEcoute() {
    setState(() {
      _etat = 'ecoute';
      _commandeTexte = '';
      _resultatTexte = '';
    });
  }

  void _stopEcoute() {
    setState(() {
      _etat = 'traitement';
      _commandeTexte = 'Allume la lumiere du salon';
    });
    Future.delayed(const Duration(seconds: 2), () {
      setState(() {
        _etat = 'succes';
        _resultatTexte = "J'ai allume la lumiere du salon";
      });
    });
  }

  void _reinitialiser() {
    setState(() {
      _etat = 'idle';
      _commandeTexte = '';
      _resultatTexte = '';
    });
  }

  Color get _couleurEtat {
    switch (_etat) {
      case 'ecoute': return const Color(0xFF1A35E8);
      case 'traitement': return const Color(0xFF00B894);
      case 'succes': return const Color(0xFF00B894);
      case 'erreur': return const Color(0xFFE17055);
      default: return const Color(0xFF6C5CE7);
    }
  }

  IconData get _iconeEtat {
    switch (_etat) {
      case 'ecoute': return Icons.mic_rounded;
      case 'traitement': return Icons.hourglass_top_rounded;
      case 'succes': return Icons.check_box_rounded;
      case 'erreur': return Icons.warning_amber_rounded;
      default: return Icons.mic_rounded;
    }
  }

  String get _texteEtat {
    switch (_etat) {
      case 'ecoute': return 'En ecoute...';
      case 'traitement': return 'Traitement en cours...';
      case 'succes': return 'Commande executee !';
      case 'erreur': return "Je n'ai pas compris";
      default: return 'Appuyez pour parler';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F5F5),
      appBar: AppBar(
        backgroundColor: const Color(0xFF1A35E8),
        foregroundColor: Colors.white,
        title: const Text('Assistant Vocal',
            style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
        actions: [
          GestureDetector(
            onTap: () {
              setState(() {
                _langue = _langue == 'FR' ? 'FON' : 'FR';
              });
            },
            child: Container(
              margin: const EdgeInsets.only(right: 16),
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                color: Colors.white.withOpacity(0.2),
                borderRadius: BorderRadius.circular(12),
              ),
              child: Text(_langue == 'FR' ? 'FR Francais' : 'BJ Fongbe',
                  style: const TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)),
            ),
          ),
        ],
      ),
      body: Column(
        children: [
          Expanded(
            child: SingleChildScrollView(
              padding: const EdgeInsets.all(20),
              child: Column(
                children: [
                  const SizedBox(height: 20),
                  _buildMicrophoneZone(),
                  const SizedBox(height: 24),
                  if (_etat == 'succes') _buildResultatSucces(),
                  if (_etat == 'erreur') _buildResultatErreur(),
                  if (_etat == 'idle') _buildExemples(),
                  const SizedBox(height: 16),
                  _buildChangerLangue(),
                ],
              ),
            ),
          ),
          _buildBoutonAction(),
        ],
      ),
      bottomNavigationBar: _buildBottomNav(context),
    );
  }

  Widget _buildMicrophoneZone() {
    return Container(
      padding: const EdgeInsets.all(32),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        children: [
          AnimatedBuilder(
            animation: _pulseAnimation,
            builder: (context, child) {
              return Transform.scale(
                scale: _etat == 'ecoute' ? _pulseAnimation.value : 1.0,
                child: Stack(
                  alignment: Alignment.center,
                  children: [
                    if (_etat == 'ecoute') ...[
                      Container(
                        width: 160, height: 160,
                        decoration: BoxDecoration(
                          color: _couleurEtat.withOpacity(0.08),
                          shape: BoxShape.circle,
                        ),
                      ),
                      Container(
                        width: 130, height: 130,
                        decoration: BoxDecoration(
                          color: _couleurEtat.withOpacity(0.15),
                          shape: BoxShape.circle,
                        ),
                      ),
                    ],
                    Container(
                      width: 100, height: 100,
                      decoration: BoxDecoration(
                        color: _couleurEtat,
                        shape: BoxShape.circle,
                      ),
                      child: Icon(_iconeEtat, color: Colors.white, size: 48),
                    ),
                  ],
                ),
              );
            },
          ),
          const SizedBox(height: 24),
          if (_etat == 'ecoute') ...[
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: List.generate(5, (i) => _buildBarre(i)),
            ),
            const SizedBox(height: 16),
          ],
          Text(
            _texteEtat,
            style: TextStyle(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: _couleurEtat,
            ),
          ),
          if (_commandeTexte.isNotEmpty) ...[
            const SizedBox(height: 8),
            Text(_commandeTexte,
                style: const TextStyle(fontSize: 14, color: Colors.grey)),
          ],
          if (_etat == 'traitement') ...[
            const SizedBox(height: 16),
            LinearProgressIndicator(
              color: _couleurEtat,
              backgroundColor: _couleurEtat.withOpacity(0.2),
            ),
          ],
        ],
      ),
    );
  }

  Widget _buildBarre(int index) {
    final heights = [20.0, 35.0, 50.0, 35.0, 20.0];
    return AnimatedBuilder(
      animation: _pulseAnimation,
      builder: (context, child) {
        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 3),
          width: 6,
          height: heights[index] * (_pulseAnimation.value),
          decoration: BoxDecoration(
            color: const Color(0xFF1A35E8),
            borderRadius: BorderRadius.circular(3),
          ),
        );
      },
    );
  }

  Widget _buildResultatSucces() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFF00B894).withOpacity(0.1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFF00B894).withOpacity(0.3)),
      ),
      child: Row(
        children: [
          const Icon(Icons.lightbulb_rounded, color: Color(0xFF00B894), size: 28),
          const SizedBox(width: 12),
          Expanded(
            child: Text(_resultatTexte,
                style: const TextStyle(fontSize: 15, fontWeight: FontWeight.w600, color: Color(0xFF00B894))),
          ),
        ],
      ),
    );
  }

  Widget _buildResultatErreur() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: const Color(0xFFE17055).withOpacity(0.1),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: const Color(0xFFE17055).withOpacity(0.3)),
      ),
      child: const Text(
        'Veuillez repeter votre commande plus clairement',
        style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600, color: Color(0xFFE17055)),
        textAlign: TextAlign.center,
      ),
    );
  }

  Widget _buildExemples() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Exemples de commandes',
            style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF1A1A2E))),
        const SizedBox(height: 12),
        ..._exemples.map((exemple) => Container(
          margin: const EdgeInsets.only(bottom: 10),
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(12),
            border: Border.all(color: Colors.grey.shade200),
          ),
          child: Row(
            children: [
              Text(_langue, style: const TextStyle(fontSize: 12, fontWeight: FontWeight.bold, color: Color(0xFF1A35E8))),
              const SizedBox(width: 12),
              Expanded(child: Text(exemple, style: const TextStyle(fontSize: 14, color: Color(0xFF1A1A2E)))),
              const Icon(Icons.play_arrow_rounded, color: Color(0xFF1A35E8), size: 20),
            ],
          ),
        )),
      ],
    );
  }

  Widget _buildChangerLangue() {
    return GestureDetector(
      onTap: () => setState(() => _langue = _langue == 'FR' ? 'FON' : 'FR'),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: Colors.grey.shade200),
        ),
        child: Row(
          children: [
            const Icon(Icons.language_rounded, color: Color(0xFF1A35E8), size: 20),
            const SizedBox(width: 12),
            const Text('Changer de langue', style: TextStyle(fontSize: 14, fontWeight: FontWeight.w600)),
            const Spacer(),
            const Icon(Icons.arrow_forward_ios_rounded, size: 14, color: Colors.grey),
          ],
        ),
      ),
    );
  }

  Widget _buildBoutonAction() {
    if (_etat == 'idle') {
      return Padding(
        padding: const EdgeInsets.all(20),
        child: GestureDetector(
          onTap: _startEcoute,
          child: Container(
            width: 72, height: 72,
            decoration: const BoxDecoration(
              color: Color(0xFF6C5CE7),
              shape: BoxShape.circle,
            ),
            child: const Icon(Icons.mic_rounded, color: Colors.white, size: 32),
          ),
        ),
      );
    }
    if (_etat == 'ecoute') {
      return Padding(
        padding: const EdgeInsets.all(20),
        child: GestureDetector(
          onTap: _stopEcoute,
          child: Container(
            width: double.infinity,
            height: 56,
            decoration: BoxDecoration(
              color: Colors.red,
              borderRadius: BorderRadius.circular(16),
            ),
            child: const Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(Icons.stop_rounded, color: Colors.white),
                SizedBox(width: 8),
                Text('Arreter l ecoute', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16)),
              ],
            ),
          ),
        ),
      );
    }
    if (_etat == 'succes') {
      return Padding(
        padding: const EdgeInsets.all(20),
        child: SizedBox(
          width: double.infinity,
          height: 56,
          child: ElevatedButton.icon(
            onPressed: _reinitialiser,
            icon: const Icon(Icons.mic_rounded),
            label: const Text('Nouvelle commande', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFF1A35E8),
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            ),
          ),
        ),
      );
    }
    if (_etat == 'erreur') {
      return Padding(
        padding: const EdgeInsets.all(20),
        child: SizedBox(
          width: double.infinity,
          height: 56,
          child: ElevatedButton.icon(
            onPressed: _reinitialiser,
            icon: const Icon(Icons.refresh_rounded),
            label: const Text('Reessayer', style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
            style: ElevatedButton.styleFrom(
              backgroundColor: const Color(0xFFE17055),
              foregroundColor: Colors.white,
              shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(16)),
            ),
          ),
        ),
      );
    }
    return const SizedBox(height: 80);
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
          _navItem(Icons.settings_outlined, 'Reglages', () {}),
        ],
      ),
    );
  }

  Widget _navItem(IconData icon, String label, VoidCallback onTap) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(icon, color: Colors.grey, size: 24),
          Text(label, style: const TextStyle(fontSize: 10, color: Colors.grey)),
        ],
      ),
    );
  }
}
