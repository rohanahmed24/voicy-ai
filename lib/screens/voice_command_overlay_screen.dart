import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../theme/voicy_theme.dart';
import '../widgets/shared_widgets.dart';

class VoiceCommandOverlayScreen extends StatelessWidget {
  final VoidCallback? onDismiss;

  const VoiceCommandOverlayScreen({super.key, this.onDismiss});

  static const _commands = [
    {'cmd': '"Start recording"', 'action': 'Begin voice capture'},
    {'cmd': '"Translate to Bengali"', 'action': 'Switch to EN→BN mode'},
    {'cmd': '"Export as PDF"', 'action': 'Export current session'},
    {'cmd': '"Show speaker profile"', 'action': 'Open diarization view'},
    {'cmd': '"Open library"', 'action': 'Navigate to Library'},
    {'cmd': '"New folder"', 'action': 'Create Jamdani folder'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.transparent,
      body: GestureDetector(
        onTap: onDismiss ?? () => Navigator.of(context).pop(),
        child: Container(
          color: VoicyColors.cosmicBlack.withOpacity(0.92),
          child: SafeArea(
            child: Center(
              child: GestureDetector(
                onTap: () {}, // prevent dismiss on tap inside
                child: Container(
                  constraints: const BoxConstraints(maxWidth: 520),
                  margin: const EdgeInsets.all(24),
                  padding: const EdgeInsets.all(28),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(24),
                    color: VoicyColors.surfaceDark,
                    border: Border.all(color: VoicyColors.gold.withOpacity(0.25), width: 1.5),
                    boxShadow: [
                      BoxShadow(color: VoicyColors.primary.withOpacity(0.15), blurRadius: 60),
                      BoxShadow(color: Colors.black.withOpacity(0.5), blurRadius: 40),
                    ],
                  ),
                  child: Column(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      // Pulsing mic
                      Stack(
                        alignment: Alignment.center,
                        children: [
                          Container(
                            width: 100, height: 100,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: VoicyColors.primary.withOpacity(0.08),
                            ),
                          ).animate(onPlay: (c) => c.repeat(reverse: true))
                            .scale(begin: const Offset(0.9, 0.9), end: const Offset(1.2, 1.2), duration: 1500.ms),
                          Container(
                            width: 72, height: 72,
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              gradient: const LinearGradient(
                                begin: Alignment.topLeft,
                                end: Alignment.bottomRight,
                                colors: [VoicyColors.primary, Color(0xFF7B2E0E)],
                              ),
                              boxShadow: [BoxShadow(color: VoicyColors.primary.withOpacity(0.6), blurRadius: 24)],
                            ),
                            child: const Icon(Icons.mic_rounded, color: Colors.white, size: 34),
                          ),
                        ],
                      ),
                      const SizedBox(height: 20),
                      const Text('Listening...', style: TextStyle(color: Colors.white, fontSize: 22, fontWeight: FontWeight.w900, letterSpacing: 1)),
                      const SizedBox(height: 6),
                      const Text('Speak a voice command', style: TextStyle(color: VoicyColors.slate400, fontSize: 13, letterSpacing: 1.5)),
                      const SizedBox(height: 20),

                      // Live waveform
                      WaveformWidget(
                        primaryColor: VoicyColors.neonCyan,
                        secondaryColor: VoicyColors.primary,
                        height: 36,
                        barCount: 24,
                      ).animate(onPlay: (c) => c.repeat(reverse: true))
                        .custom(duration: 800.ms, builder: (ctx, val, child) => Opacity(opacity: 0.5 + 0.5 * val, child: child)),

                      const SizedBox(height: 24),
                      Divider(color: VoicyColors.glassBorder),
                      const SizedBox(height: 16),
                      const Align(
                        alignment: Alignment.centerLeft,
                        child: Text('AVAILABLE COMMANDS', style: TextStyle(color: VoicyColors.slate500, fontSize: 10, letterSpacing: 2.5, fontWeight: FontWeight.w600)),
                      ),
                      const SizedBox(height: 12),

                      ..._commands.asMap().entries.map((e) {
                        final c = e.value;
                        return Padding(
                          padding: const EdgeInsets.only(bottom: 8),
                          child: Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                                decoration: BoxDecoration(
                                  borderRadius: BorderRadius.circular(8),
                                  color: VoicyColors.neonCyan.withOpacity(0.06),
                                  border: Border.all(color: VoicyColors.neonCyan.withOpacity(0.2)),
                                ),
                                child: Text(c['cmd']!, style: const TextStyle(color: VoicyColors.neonCyan, fontSize: 11, fontWeight: FontWeight.w600)),
                              ),
                              const SizedBox(width: 10),
                              const Icon(Icons.arrow_right_alt_rounded, color: Color(0xFF475569), size: 16),
                              const SizedBox(width: 6),
                              Text(c['action']!, style: const TextStyle(color: VoicyColors.slate400, fontSize: 12)),
                            ],
                          ),
                        ).animate().fadeIn(delay: (e.key * 80).ms);
                      }),

                      const SizedBox(height: 16),
                      GestureDetector(
                        onTap: onDismiss ?? () => Navigator.of(context).pop(),
                        child: Container(
                          width: double.infinity,
                          height: 44,
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(12),
                            border: Border.all(color: VoicyColors.glassBorder),
                            color: VoicyColors.glassLight,
                          ),
                          child: const Center(
                            child: Text('Dismiss', style: TextStyle(color: VoicyColors.slate400, fontSize: 13, fontWeight: FontWeight.w500)),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

