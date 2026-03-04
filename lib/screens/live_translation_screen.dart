import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../theme/voicy_theme.dart';
import '../widgets/shared_widgets.dart';

class LiveTranslationScreen extends StatelessWidget {
  final VoidCallback? onBack;

  const LiveTranslationScreen({super.key, this.onBack});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: VoicyColors.cosmicBlack,
      body: CosmicBackground(
        child: SafeArea(
          child: Column(
            children: [
              _buildHeader(),
              Container(height: 1, color: VoicyColors.primary.withOpacity(0.2)),
              Expanded(
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: LayoutBuilder(builder: (context, constraints) {
                    if (constraints.maxWidth > 600) {
                      return Row(
                        children: [
                          Expanded(child: _buildPanel(isSource: true)),
                          const SizedBox(width: 16),
                          Expanded(child: _buildPanel(isSource: false)),
                        ],
                      );
                    }
                    return Column(
                      children: [
                        Expanded(child: _buildPanel(isSource: true)),
                        const SizedBox(height: 16),
                        Expanded(child: _buildPanel(isSource: false)),
                      ],
                    );
                  }),
                ),
              ),
              _buildWaveformFooter(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      height: 56,
      padding: const EdgeInsets.symmetric(horizontal: 24),
      color: VoicyColors.cosmicBlack.withOpacity(0.9),
      child: Row(
        children: [
          IconButton(
            onPressed: onBack,
            icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white, size: 18),
          ),
          const SizedBox(width: 8),
          const VoicyLogo(size: 22, color: VoicyColors.primary),
          const SizedBox(width: 10),
          const Text('Voicy', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18, letterSpacing: 1.5)),
          const Spacer(),
          _iconBtn(Icons.settings_rounded),
          const SizedBox(width: 8),
          _iconBtn(Icons.person_rounded),
        ],
      ),
    );
  }

  Widget _iconBtn(IconData icon) {
    return Container(
      width: 36, height: 36,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(10),
        border: Border.all(color: VoicyColors.primary.withOpacity(0.2)),
        color: VoicyColors.primary.withOpacity(0.08),
      ),
      child: Icon(icon, color: VoicyColors.primary, size: 18),
    );
  }

  Widget _buildPanel({required bool isSource}) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        color: const Color(0xFF14141900).withOpacity(0.6),
        border: Border.all(color: VoicyColors.gold.withOpacity(0.3)),
        boxShadow: [
          BoxShadow(
            color: (isSource ? VoicyColors.neonCyan : VoicyColors.primary).withOpacity(0.05),
            blurRadius: 24,
          )
        ],
      ),
      child: Column(
        children: [
          // Panel header
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
            decoration: BoxDecoration(
              borderRadius: const BorderRadius.vertical(top: Radius.circular(16)),
              gradient: LinearGradient(
                colors: isSource
                    ? [VoicyColors.primary.withOpacity(0.06), Colors.transparent]
                    : [VoicyColors.primary.withOpacity(0.12), Colors.transparent],
              ),
              border: Border(bottom: BorderSide(color: VoicyColors.primary.withOpacity(0.1))),
            ),
            child: Row(
              children: [
                Container(
                  width: 36, height: 36,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: isSource ? VoicyColors.surfaceDark : VoicyColors.primary.withOpacity(0.2),
                    border: Border.all(color: VoicyColors.primary.withOpacity(0.3)),
                  ),
                  child: Center(child: Text(
                    isSource ? 'EN' : 'BN',
                    style: TextStyle(
                      color: isSource ? VoicyColors.slate300 : VoicyColors.primary,
                      fontSize: 11, fontWeight: FontWeight.bold,
                    ),
                  )),
                ),
                const SizedBox(width: 12),
                Text(
                  isSource ? 'English (Source)' : 'বাংলা (Translation)',
                  style: TextStyle(
                    color: isSource ? VoicyColors.slate200 : VoicyColors.primary,
                    fontSize: 15, fontWeight: FontWeight.w600, letterSpacing: 0.5,
                  ),
                ),
                const Spacer(),
                Icon(
                  isSource ? Icons.mic_rounded : Icons.translate_rounded,
                  color: VoicyColors.primary,
                  size: 18,
                ),
              ],
            ),
          ),

          // Content
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: isSource ? _sourceText() : _translatedText(),
            ),
          ),
        ],
      ),
    ).animate().fadeIn(delay: isSource ? 0.ms : 200.ms);
  }

  Widget _sourceText() {
    return RichText(
      text: const TextSpan(
        style: TextStyle(color: VoicyColors.slate300, fontSize: 20, height: 1.7, fontWeight: FontWeight.w300),
        children: [
          TextSpan(text: 'Welcome to the global conference. Today, we are discussing the intersection of '),
          TextSpan(
            text: 'technology',
            style: TextStyle(
              color: VoicyColors.neonCyan,
              shadows: [Shadow(color: VoicyColors.neonCyan, blurRadius: 10)],
              fontWeight: FontWeight.w600,
            ),
          ),
          TextSpan(text: ' and '),
          TextSpan(
            text: 'culture',
            style: TextStyle(
              color: VoicyColors.neonCyan,
              shadows: [Shadow(color: VoicyColors.neonCyan, blurRadius: 10)],
              fontWeight: FontWeight.w600,
            ),
          ),
          TextSpan(text: '. As we look to the future, it is essential that we preserve our heritage...'),
        ],
      ),
    );
  }

  Widget _translatedText() {
    return RichText(
      text: const TextSpan(
        style: TextStyle(color: VoicyColors.slate200, fontSize: 24, height: 1.8, fontWeight: FontWeight.w500),
        children: [
          TextSpan(text: 'বিশ্ব সম্মেলনে স্বাগতম। আজ আমরা আলোচনা করছি '),
          TextSpan(
            text: 'প্রযুক্তি',
            style: TextStyle(
              color: VoicyColors.primary,
              shadows: [Shadow(color: VoicyColors.primary, blurRadius: 10)],
              fontWeight: FontWeight.bold,
            ),
          ),
          TextSpan(text: ' এবং '),
          TextSpan(
            text: 'সংস্কৃতির',
            style: TextStyle(
              color: VoicyColors.primary,
              shadows: [Shadow(color: VoicyColors.primary, blurRadius: 10)],
              fontWeight: FontWeight.bold,
            ),
          ),
          TextSpan(text: ' সংযোগস্থল নিয়ে। আমরা যখন ভবিষ্যতের দিকে তাকাই, তখন আমাদের ঐতিহ্য সংরক্ষণ করা অপরিহার্য...'),
        ],
      ),
    );
  }

  Widget _buildWaveformFooter() {
    return Container(
      height: 56,
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: VoicyColors.primary.withOpacity(0.2))),
        color: VoicyColors.cosmicBlack.withOpacity(0.9),
      ),
      child: Center(
        child: WaveformWidget(
          primaryColor: VoicyColors.primary,
          secondaryColor: VoicyColors.neonCyan,
          barCount: 32,
          height: 32,
        ).animate(onPlay: (c) => c.repeat(reverse: true)).custom(
          duration: 1500.ms,
          builder: (context, value, child) => Opacity(opacity: 0.6 + 0.4 * value, child: child),
        ),
      ),
    );
  }
}
