import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../theme/voicy_theme.dart';
import '../widgets/shared_widgets.dart';

class TutorialScreen extends StatelessWidget {
  final VoidCallback? onDone;

  const TutorialScreen({super.key, this.onDone});

  static const _steps = [
    {'icon': Icons.mic_rounded, 'title': 'Start Recording', 'desc': 'Tap the golden microphone to begin voice capture. Voicy listens in real-time across all languages.'},
    {'icon': Icons.translate_rounded, 'title': 'Live Translation', 'desc': 'Enable the split-view to see Bengali and English transcriptions side by side with glowing highlights.'},
    {'icon': Icons.folder_special_rounded, 'title': 'Organize Library', 'desc': 'Save recordings into Jamdani-inspired folders. Pin favorites for quick access.'},
    {'icon': Icons.download_rounded, 'title': 'Export & Share', 'desc': 'Export as PDF, DOCX, SRT or JSON. Share with your team in one tap.'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: VoicyColors.cosmicBlack,
      body: CosmicBackground(
        child: SafeArea(
          child: Column(
            children: [
              Padding(
                padding: const EdgeInsets.fromLTRB(24, 24, 24, 0),
                child: Row(
                  children: [
                    const VoicyLogo(color: VoicyColors.gold, size: 28),
                    const SizedBox(width: 10),
                    const GoldGradientText('Tutorial Guide', fontSize: 22),
                    const Spacer(),
                    GestureDetector(
                      onTap: onDone,
                      child: const Text('Skip', style: TextStyle(color: VoicyColors.slate500, fontSize: 14)),
                    ),
                  ],
                ),
              ),

              Expanded(
                child: ListView.builder(
                  padding: const EdgeInsets.all(24),
                  itemCount: _steps.length,
                  itemBuilder: (context, index) {
                    final step = _steps[index];
                    return _stepCard(
                      number: index + 1,
                      icon: step['icon'] as IconData,
                      title: step['title'] as String,
                      desc: step['desc'] as String,
                    ).animate().fadeIn(delay: (index * 150).ms).slideX(begin: 0.05, end: 0);
                  },
                ),
              ),

              // Gold foil tips
              Container(
                margin: const EdgeInsets.all(24),
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(16),
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [Color(0xFF1C1500), Color(0xFF2A1E00)],
                  ),
                  border: Border.all(color: VoicyColors.gold.withOpacity(0.4)),
                ),
                child: Column(
                  children: [
                    const Row(
                      children: [
                        Icon(Icons.tips_and_updates_rounded, color: VoicyColors.gold, size: 20),
                        SizedBox(width: 8),
                        Text('Pro Tip', style: TextStyle(color: VoicyColors.gold, fontWeight: FontWeight.bold, fontSize: 14, letterSpacing: 1)),
                      ],
                    ),
                    const SizedBox(height: 8),
                    const Text(
                      'Use the Speaker Diarization feature to automatically separate voices in multi-speaker recordings. Perfect for meetings and interviews.',
                      style: TextStyle(color: VoicyColors.slate300, fontSize: 13, height: 1.6),
                    ),
                  ],
                ),
              ),

              Padding(
                padding: const EdgeInsets.fromLTRB(24, 0, 24, 24),
                child: SizedBox(
                  width: double.infinity,
                  child: FilledButton(
                    style: FilledButton.styleFrom(
                      backgroundColor: VoicyColors.primary,
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                    onPressed: onDone,
                    child: const Text('Get Started', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16, letterSpacing: 1)),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _stepCard({required int number, required IconData icon, required String title, required String desc}) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: VoicyColors.gold.withOpacity(0.15)),
        color: VoicyColors.surfaceDark,
      ),
      child: Row(
        children: [
          Container(
            width: 52, height: 52,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              gradient: const LinearGradient(
                colors: [VoicyColors.gold, VoicyColors.primary],
              ),
              boxShadow: [BoxShadow(color: VoicyColors.gold.withOpacity(0.3), blurRadius: 16)],
            ),
            child: Center(child: Icon(icon, color: Colors.white, size: 26)),
          ),
          const SizedBox(width: 16),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('$number. $title', style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 15)),
                const SizedBox(height: 4),
                Text(desc, style: const TextStyle(color: VoicyColors.slate400, fontSize: 13, height: 1.5)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
