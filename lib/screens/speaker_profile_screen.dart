import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../theme/voicy_theme.dart';
import '../widgets/shared_widgets.dart';

class SpeakerProfileScreen extends StatelessWidget {
  final VoidCallback? onBack;

  const SpeakerProfileScreen({super.key, this.onBack});

  static const _speakers = [
    {'name': 'Rahim', 'lang': 'Bengali', 'color': VoicyColors.primary, 'time': '14:35', 'percent': 0.6},
    {'name': 'Sarah', 'lang': 'English', 'color': VoicyColors.neonCyan, 'time': '09:22', 'percent': 0.38},
    {'name': 'Unknown 3', 'lang': 'Mixed', 'color': VoicyColors.gold, 'time': '00:18', 'percent': 0.02},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: VoicyColors.cosmicBlack,
      body: CosmicBackground(
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                IconButton(
                  onPressed: onBack,
                  icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white, size: 18),
                ),
                const SizedBox(height: 12),
                const Text('Speaker Profiles', style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.w900)),
                const SizedBox(height: 4),
                const Text('Voice Diarization Analysis', style: TextStyle(color: VoicyColors.slate400, fontSize: 13, letterSpacing: 2)),
                const SizedBox(height: 28),

                // Session summary card
                GlassCard(
                  borderRadius: 16,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Row(
                        children: [
                          Icon(Icons.multitrack_audio_rounded, color: VoicyColors.primary, size: 18),
                          SizedBox(width: 8),
                          Text('Session Analysis', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 15)),
                        ],
                      ),
                      const SizedBox(height: 16),
                      WaveformWidget(
                        primaryColor: VoicyColors.primary,
                        secondaryColor: VoicyColors.neonCyan,
                        height: 60,
                        barCount: 30,
                      ),
                      const SizedBox(height: 16),
                      Row(
                        mainAxisAlignment: MainAxisAlignment.spaceAround,
                        children: [
                          _statBox('3', 'Speakers'),
                          _statBox('24:15', 'Duration'),
                          _statBox('2', 'Languages'),
                        ],
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 24),
                const Text('Identified Speakers', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w700)),
                const SizedBox(height: 12),

                ..._speakers.asMap().entries.map((entry) {
                  final s = entry.value;
                  return _speakerCard(
                    name: s['name'] as String,
                    lang: s['lang'] as String,
                    color: s['color'] as Color,
                    time: s['time'] as String,
                    percent: s['percent'] as double,
                  ).animate().fadeIn(delay: (entry.key * 150).ms).slideX(begin: -0.05);
                }),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _statBox(String value, String label) {
    return Column(
      children: [
        Text(value, style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w900)),
        Text(label, style: const TextStyle(color: VoicyColors.slate500, fontSize: 11, letterSpacing: 1)),
      ],
    );
  }

  Widget _speakerCard({
    required String name,
    required String lang,
    required Color color,
    required String time,
    required double percent,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: color.withOpacity(0.2)),
        color: VoicyColors.surfaceDark,
      ),
      child: Column(
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: 22,
                backgroundColor: color.withOpacity(0.15),
                child: Text(name[0], style: TextStyle(color: color, fontSize: 18, fontWeight: FontWeight.bold)),
              ),
              const SizedBox(width: 14),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(name, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 15)),
                    Text(lang, style: TextStyle(color: color, fontSize: 12)),
                  ],
                ),
              ),
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(8),
                  color: color.withOpacity(0.1),
                  border: Border.all(color: color.withOpacity(0.2)),
                ),
                child: Text(time, style: TextStyle(color: color, fontSize: 13, fontWeight: FontWeight.bold, fontFamily: 'monospace')),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(4),
                  child: LinearProgressIndicator(
                    value: percent,
                    backgroundColor: VoicyColors.surfaceDarker,
                    valueColor: AlwaysStoppedAnimation(color),
                    minHeight: 6,
                  ),
                ),
              ),
              const SizedBox(width: 12),
              Text('${(percent * 100).round()}%', style: TextStyle(color: color, fontSize: 12, fontWeight: FontWeight.bold)),
            ],
          ),
        ],
      ),
    );
  }
}
