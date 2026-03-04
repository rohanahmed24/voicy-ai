import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../theme/voicy_theme.dart';
import '../widgets/shared_widgets.dart';

class TermsOfServiceScreen extends StatelessWidget {
  final VoidCallback? onAccept;

  const TermsOfServiceScreen({super.key, this.onAccept});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: VoicyColors.cosmicBlack,
      body: CosmicBackground(
        child: SafeArea(
          child: Column(
            children: [
              _buildHeader(),
              Expanded(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Gold foil headline
                      Center(
                        child: Column(
                          children: [
                            ShaderMask(
                              shaderCallback: (b) => VoicyColors.goldGradient.createShader(b),
                              child: const Text(
                                'Terms of Service',
                                style: TextStyle(color: Colors.white, fontSize: 36, fontWeight: FontWeight.w900),
                                textAlign: TextAlign.center,
                              ),
                            ).animate().fadeIn().scale(begin: const Offset(0.95, 0.95)),
                            const SizedBox(height: 6),
                            const Text('Gold Foil Edition', style: TextStyle(color: VoicyColors.gold, fontSize: 12, letterSpacing: 4)),
                            const SizedBox(height: 4),
                            const Text('Last updated: January 2025', style: TextStyle(color: VoicyColors.slate500, fontSize: 11)),
                          ],
                        ),
                      ),
                      _goldDivider(),

                      _section('1. Acceptance of Terms',
                        'By accessing or using Voicy AI ("Service"), you agree to be bound by these Terms of Service. If you do not agree, please discontinue use immediately.'),
                      _section('2. Description of Service',
                        'Voicy AI provides AI-powered voice transcription, translation, and speaker diarization services with a focus on South Asian language preservation, particularly Bengali heritage content.'),
                      _section('3. User Data & Privacy',
                        'Your voice recordings are encrypted in transit and at rest using AES-256. We do not sell your data to third parties. Bengali script content is processed with cultural sensitivity protocols.'),
                      _section('4. Permitted Use',
                        'You may use Voicy for personal, educational, and commercial transcription. Prohibited uses include illegal content, impersonation, and systematic data scraping of our API.'),
                      _section('5. Intellectual Property',
                        'Your transcription content remains your property. Voicy AI retains rights to aggregated, anonymized usage data for model improvement.'),
                      _section('6. Subscription & Billing',
                        'Pro and Enterprise plans are billed monthly or annually. Cancellations take effect at the end of the current billing cycle. No refunds for partial months.'),
                      _section('7. Limitation of Liability',
                        'Voicy AI provides the Service "as-is" with no warranties. We are not liable for transcription errors, data loss, or indirect damages. Accuracy may vary by language, accent, and audio quality.'),
                      _section('8. Governing Law',
                        'These terms are governed by the laws of Bangladesh, with international dispute resolution via UNCITRAL arbitration.'),
                      _goldDivider(),
                    ],
                  ),
                ),
              ),
              // Accept footer
              Container(
                padding: const EdgeInsets.all(20),
                decoration: BoxDecoration(
                  border: Border(top: BorderSide(color: VoicyColors.gold.withOpacity(0.2))),
                  gradient: LinearGradient(
                    begin: Alignment.topCenter,
                    end: Alignment.bottomCenter,
                    colors: [Colors.transparent, VoicyColors.cosmicBlack],
                  ),
                ),
                child: Column(
                  children: [
                    Row(
                      children: [
                        const Icon(Icons.info_outline_rounded, color: VoicyColors.slate500, size: 14),
                        const SizedBox(width: 8),
                        const Expanded(
                          child: Text(
                            'By tapping Accept, you agree to all terms above.',
                            style: TextStyle(color: VoicyColors.slate500, fontSize: 11),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 12),
                    SizedBox(
                      width: double.infinity,
                      child: FilledButton(
                        style: FilledButton.styleFrom(
                          backgroundColor: VoicyColors.primary,
                          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(14)),
                          padding: const EdgeInsets.symmetric(vertical: 16),
                          shadowColor: VoicyColors.primary.withOpacity(0.5),
                          elevation: 8,
                        ),
                        onPressed: onAccept,
                        child: const Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            Icon(Icons.check_circle_rounded, size: 18),
                            SizedBox(width: 8),
                            Text('Accept & Continue', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 15, letterSpacing: 0.5)),
                          ],
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      decoration: BoxDecoration(border: Border(bottom: BorderSide(color: VoicyColors.gold.withOpacity(0.15)))),
      child: Row(
        children: [
          const VoicyLogo(size: 22, color: VoicyColors.primary),
          const SizedBox(width: 10),
          const Text('Voicy', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18, letterSpacing: 1.5)),
        ],
      ),
    );
  }

  Widget _section(String title, String content) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 20),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 15)),
          const SizedBox(height: 8),
          Text(content, style: const TextStyle(color: VoicyColors.slate400, fontSize: 13, height: 1.7)),
        ],
      ),
    );
  }

  Widget _goldDivider() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 20),
      child: Row(
        children: [
          Expanded(child: Container(height: 1, decoration: BoxDecoration(gradient: LinearGradient(colors: [Colors.transparent, VoicyColors.gold.withOpacity(0.4)])))),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: const Icon(Icons.auto_awesome, color: VoicyColors.gold, size: 14),
          ),
          Expanded(child: Container(height: 1, decoration: BoxDecoration(gradient: LinearGradient(colors: [VoicyColors.gold.withOpacity(0.4), Colors.transparent])))),
        ],
      ),
    );
  }
}
