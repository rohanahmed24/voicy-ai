import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../theme/voicy_theme.dart';
import '../widgets/shared_widgets.dart';

class AIInsightsScreen extends StatelessWidget {
  final VoidCallback? onBack;
  final VoidCallback? onExport;

  const AIInsightsScreen({super.key, this.onBack, this.onExport});

  @override
  Widget build(BuildContext context) {
    // Light-mode flavored screen with cosmic accents
    return Scaffold(
      backgroundColor: const Color(0xFFF8F6F6),
      body: SafeArea(
        child: Column(
          children: [
            _buildHeader(),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('AI Insights', style: TextStyle(
                      color: Color(0xFF0A0A0F), fontSize: 30, fontWeight: FontWeight.w900,
                    )),
                    const SizedBox(height: 4),
                    const Text('Powered by cosmic intelligence', style: TextStyle(color: Color(0xFF64748B), fontSize: 13, letterSpacing: 1.5)),
                    const SizedBox(height: 24),

                    // Summary card
                    _insightCard(
                      icon: Icons.summarize_rounded,
                      title: 'Smart Summary',
                      content: 'This session covered project timelines, Bengali-English collaboration, and cultural integration of digital tools in modern workflows.',
                      accent: VoicyColors.primary,
                      isLight: true,
                    ).animate().fadeIn(delay: 100.ms),

                    // Sentiment card
                    _insightCard(
                      icon: Icons.mood_rounded,
                      title: 'Sentiment Analysis',
                      content: 'Overall Positive (82%). The conversation maintained a professional yet warm tone with collaborative language patterns.',
                      accent: const Color(0xFF22C55E),
                      isLight: true,
                      child: _sentimentBar(),
                    ).animate().fadeIn(delay: 200.ms),

                    // Keywords
                    _insightCard(
                      icon: Icons.label_rounded,
                      title: 'Key Topics',
                      accent: VoicyColors.neonCyan,
                      isLight: true,
                      child: Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: ['Timeline', 'Design', 'Bengali Heritage', 'Collaboration', 'Digital Tools', 'বাংলাদেশ', 'Project'].map((t) =>
                          Container(
                            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                            decoration: BoxDecoration(
                              borderRadius: BorderRadius.circular(20),
                              color: VoicyColors.primary.withOpacity(0.08),
                              border: Border.all(color: VoicyColors.primary.withOpacity(0.2)),
                            ),
                            child: Text(t, style: const TextStyle(color: VoicyColors.primary, fontSize: 12, fontWeight: FontWeight.w600)),
                          )
                        ).toList(),
                      ),
                    ).animate().fadeIn(delay: 300.ms),

                    // Speaker stats
                    _insightCard(
                      icon: Icons.people_alt_rounded,
                      title: 'Speaker Breakdown',
                      accent: VoicyColors.gold,
                      isLight: true,
                      child: Column(
                        children: [
                          _miniSpeakerRow('Rahim', '60%', VoicyColors.primary, 0.6),
                          const SizedBox(height: 10),
                          _miniSpeakerRow('Sarah', '38%', VoicyColors.neonCyan, 0.38),
                          const SizedBox(height: 10),
                          _miniSpeakerRow('Other', '2%', VoicyColors.gold, 0.02),
                        ],
                      ),
                    ).animate().fadeIn(delay: 400.ms),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      decoration: const BoxDecoration(
        border: Border(bottom: BorderSide(color: Color(0xFFE2E8F0))),
        color: Color(0xFFF8F6F6),
      ),
      child: Row(
        children: [
          IconButton(
            onPressed: onBack,
            icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Color(0xFF0A0A0F), size: 18),
          ),
          const SizedBox(width: 8),
          const VoicyLogo(size: 22, color: VoicyColors.primary),
          const SizedBox(width: 10),
          const Text('Voicy', style: TextStyle(color: Color(0xFF0A0A0F), fontWeight: FontWeight.bold, fontSize: 18, letterSpacing: 1.5)),
          const Spacer(),
          IconButton(
            onPressed: onExport,
            icon: Icon(Icons.ios_share_rounded, color: VoicyColors.slate500, size: 22),
          ),
          const SizedBox(width: 8),
          Icon(Icons.more_vert_rounded, color: VoicyColors.slate500, size: 22),
        ],
      ),
    );
  }

  Widget _insightCard({
    required IconData icon,
    required String title,
    String? content,
    required Color accent,
    bool isLight = false,
    Widget? child,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 16),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: Colors.white,
        border: Border.all(color: const Color(0xFFE2E8F0)),
        boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.05), blurRadius: 16, offset: const Offset(0, 4))],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: accent.withOpacity(0.1),
                ),
                child: Icon(icon, color: accent, size: 20),
              ),
              const SizedBox(width: 12),
              Text(title, style: const TextStyle(color: Color(0xFF1E293B), fontWeight: FontWeight.w700, fontSize: 15)),
            ],
          ),
          if (content != null) ...[
            const SizedBox(height: 14),
            Text(content, style: const TextStyle(color: Color(0xFF64748B), fontSize: 13, height: 1.6)),
          ],
          if (child != null) ...[
            const SizedBox(height: 14),
            child,
          ],
        ],
      ),
    );
  }

  Widget _sentimentBar() {
    return Column(
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(6),
          child: LinearProgressIndicator(
            value: 0.82,
            minHeight: 10,
            backgroundColor: const Color(0xFFE2E8F0),
            valueColor: const AlwaysStoppedAnimation(Color(0xFF22C55E)),
          ),
        ),
        const SizedBox(height: 6),
        const Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text('Negative', style: TextStyle(color: Color(0xFF64748B), fontSize: 11)),
            Text('82% Positive', style: TextStyle(color: Color(0xFF22C55E), fontSize: 11, fontWeight: FontWeight.bold)),
          ],
        ),
      ],
    );
  }

  Widget _miniSpeakerRow(String name, String pct, Color color, double val) {
    return Row(
      children: [
        CircleAvatar(radius: 14, backgroundColor: color.withOpacity(0.15), child: Text(name[0], style: TextStyle(color: color, fontSize: 12, fontWeight: FontWeight.bold))),
        const SizedBox(width: 10),
        Expanded(
          child: ClipRRect(
            borderRadius: BorderRadius.circular(4),
            child: LinearProgressIndicator(
              value: val, minHeight: 8,
              backgroundColor: const Color(0xFFE2E8F0),
              valueColor: AlwaysStoppedAnimation(color),
            ),
          ),
        ),
        const SizedBox(width: 10),
        Text(pct, style: TextStyle(color: color, fontSize: 12, fontWeight: FontWeight.bold)),
      ],
    );
  }
}
