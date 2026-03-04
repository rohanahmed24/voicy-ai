import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../theme/voicy_theme.dart';
import '../widgets/shared_widgets.dart';

class ExportModalScreen extends StatelessWidget {
  final VoidCallback? onClose;

  const ExportModalScreen({super.key, this.onClose});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: VoicyColors.cosmicBlack.withOpacity(0.85),
      body: CosmicBackground(
        child: Center(
          child: Container(
            margin: const EdgeInsets.all(24),
            constraints: const BoxConstraints(maxWidth: 480),
            child: GlassCard(
              borderRadius: 20,
              borderColor: VoicyColors.gold.withOpacity(0.3),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  // Header
                  Row(
                    children: [
                      Container(
                        padding: const EdgeInsets.all(10),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          gradient: const LinearGradient(colors: [VoicyColors.gold, VoicyColors.primary]),
                        ),
                        child: const Icon(Icons.download_rounded, color: Colors.white, size: 20),
                      ),
                      const SizedBox(width: 12),
                      const Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text('Export Recording', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 17)),
                          Text('Choose format & options', style: TextStyle(color: VoicyColors.slate500, fontSize: 11)),
                        ],
                      ),
                      const Spacer(),
                      GestureDetector(
                        onTap: onClose ?? () => Navigator.of(context).pop(),
                        child: const Icon(Icons.close_rounded, color: VoicyColors.slate400, size: 22),
                      ),
                    ],
                  ),
                  const SizedBox(height: 20),
                  Divider(color: VoicyColors.glassBorder),
                  const SizedBox(height: 16),

                  const Text('Export Format', style: TextStyle(color: VoicyColors.slate400, fontSize: 11, letterSpacing: 2)),
                  const SizedBox(height: 12),

                  Wrap(
                    spacing: 10,
                    runSpacing: 10,
                    children: ['TXT', 'DOCX', 'PDF', 'SRT', 'JSON', 'XLSX'].asMap().entries.map((e) {
                      final active = e.key == 2;
                      return GestureDetector(
                        child: Container(
                          padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(10),
                            color: active ? VoicyColors.primary.withOpacity(0.12) : VoicyColors.surfaceDark,
                            border: Border.all(color: active ? VoicyColors.primary : VoicyColors.glassBorder, width: active ? 1.5 : 1),
                          ),
                          child: Text(e.value, style: TextStyle(
                            color: active ? VoicyColors.primary : VoicyColors.slate400,
                            fontWeight: active ? FontWeight.bold : FontWeight.normal,
                            fontSize: 13,
                          )),
                        ),
                      );
                    }).toList(),
                  ),

                  const SizedBox(height: 20),
                  const Text('Options', style: TextStyle(color: VoicyColors.slate400, fontSize: 11, letterSpacing: 2)),
                  const SizedBox(height: 12),

                  _optionToggle('Include timestamps', true),
                  _optionToggle('Speaker labels', true),
                  _optionToggle('Include translations', false),
                  _optionToggle('Jamdani watermark', true),

                  const SizedBox(height: 20),
                  Divider(color: VoicyColors.glassBorder),
                  const SizedBox(height: 16),

                  SizedBox(
                    width: double.infinity,
                    child: FilledButton.icon(
                      style: FilledButton.styleFrom(
                        backgroundColor: VoicyColors.primary,
                        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                        padding: const EdgeInsets.symmetric(vertical: 14),
                        shadowColor: VoicyColors.primary.withOpacity(0.4),
                        elevation: 8,
                      ),
                      onPressed: onClose ?? () => Navigator.of(context).pop(),
                      icon: const Icon(Icons.download_rounded, size: 18),
                      label: const Text('Export as PDF', style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 1)),
                    ),
                  ),
                ],
              ),
            ).animate().fadeIn(duration: 400.ms).scale(begin: const Offset(0.95, 0.95)),
          ),
        ),
      ),
    );
  }

  Widget _optionToggle(String label, bool value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Expanded(child: Text(label, style: const TextStyle(color: VoicyColors.slate300, fontSize: 14))),
          Switch(
            value: value,
            onChanged: (_) {},
            activeColor: VoicyColors.primary,
            activeTrackColor: VoicyColors.primary.withOpacity(0.2),
            inactiveTrackColor: VoicyColors.surfaceDark,
            inactiveThumbColor: VoicyColors.slate500,
          ),
        ],
      ),
    );
  }
}
