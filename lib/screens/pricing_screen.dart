import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../theme/voicy_theme.dart';
import '../widgets/shared_widgets.dart';

class PricingScreen extends StatelessWidget {
  final VoidCallback? onBack;

  const PricingScreen({super.key, this.onBack});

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
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
                  child: Column(
                    children: [
                      const Text(
                        'Pricing & Plans',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 40,
                          fontWeight: FontWeight.w900,
                          letterSpacing: -1,
                        ),
                      ).animate().fadeIn(),
                      const SizedBox(height: 12),
                      const Text(
                        'Experience luxury voice transcription with plans tailored for you,\ndesigned with the elegance of Bengali heritage.',
                        style: TextStyle(color: VoicyColors.slate400, fontSize: 15, height: 1.6),
                        textAlign: TextAlign.center,
                      ),
                      const SizedBox(height: 40),

                      // Plans
                      LayoutBuilder(builder: (ctx, constraints) {
                        final wide = constraints.maxWidth > 800;
                        if (wide) {
                          return IntrinsicHeight(
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.center,
                              children: [
                                Expanded(child: _basicPlan()),
                                const SizedBox(width: 12),
                                Expanded(child: _proPlan()),
                                const SizedBox(width: 12),
                                Expanded(child: _enterprisePlan()),
                              ],
                            ),
                          );
                        }
                        return Column(
                          children: [
                            _basicPlan(),
                            const SizedBox(height: 16),
                            _proPlan(),
                            const SizedBox(height: 16),
                            _enterprisePlan(),
                          ],
                        );
                      }),

                      const SizedBox(height: 40),
                      // Footer links
                      Wrap(
                        alignment: WrapAlignment.center,
                        spacing: 32,
                        children: ['Terms of Service', 'Privacy Policy', 'Contact Us'].map((s) =>
                          Text(s, style: const TextStyle(color: VoicyColors.slate500, fontSize: 12, letterSpacing: 1.5, decoration: TextDecoration.underline, decorationColor: VoicyColors.slate700)),
                        ).toList(),
                      ),
                    ],
                  ),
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
      padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 16),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: VoicyColors.glassBorder)),
      ),
      child: Row(
        children: [
          IconButton(
            onPressed: onBack,
            icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white, size: 18),
          ),
          const SizedBox(width: 8),
          const VoicyLogo(size: 22),
          const SizedBox(width: 10),
          const Text('Voicy', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18, letterSpacing: 1.5)),
          const Spacer(),
          _navLink('Features'), const SizedBox(width: 20),
          _navLink('Pricing'), const SizedBox(width: 20),
          _navLink('About'), const SizedBox(width: 20),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              border: Border.all(color: VoicyColors.gold.withOpacity(0.4)),
              color: VoicyColors.gold.withOpacity(0.06),
            ),
            child: const Text('Sign Up', style: TextStyle(color: VoicyColors.gold, fontSize: 13, fontWeight: FontWeight.bold, letterSpacing: 1)),
          ),
        ],
      ),
    );
  }

  Widget _navLink(String label) {
    return Text(label.toUpperCase(), style: const TextStyle(color: VoicyColors.slate400, fontSize: 12, letterSpacing: 2));
  }

  Widget _basicPlan() {
    return GlassCard(
      borderRadius: 20,
      padding: const EdgeInsets.all(28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Basic / বেসিক', style: TextStyle(color: VoicyColors.slate300, fontWeight: FontWeight.bold, fontSize: 14, letterSpacing: 2)),
          const SizedBox(height: 12),
          const Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text('\$0', style: TextStyle(color: Colors.white, fontSize: 40, fontWeight: FontWeight.w900)),
              SizedBox(width: 6),
              Text('/ MONTH', style: TextStyle(color: VoicyColors.slate500, fontSize: 11, letterSpacing: 2)),
            ],
          ),
          const Divider(color: VoicyColors.glassBorder, height: 28),
          _feature('5 hours of transcription/month'),
          _feature('Standard accuracy'),
          _feature('Basic export options'),
          const SizedBox(height: 20),
          NeonBorderButton(label: 'SELECT BASIC', glowColor: VoicyColors.slate400, width: double.infinity),
        ],
      ),
    );
  }

  Widget _proPlan() {
    return Transform.scale(
      scale: 1.04,
      child: Container(
        padding: const EdgeInsets.all(32),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(20),
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [Color(0xFF2A1F00), Color(0xFF1A1300)],
          ),
          border: Border.all(color: VoicyColors.gold.withOpacity(0.5), width: 1.5),
          boxShadow: [
            BoxShadow(color: VoicyColors.gold.withOpacity(0.2), blurRadius: 32),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              children: [
                const GoldGradientText('Pro / প্রিমিয়াম', fontSize: 16),
                const Spacer(),
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    color: VoicyColors.gold,
                  ),
                  child: const Text('MOST POPULAR', style: TextStyle(color: Colors.black, fontSize: 9, fontWeight: FontWeight.w900, letterSpacing: 1)),
                ),
              ],
            ),
            const SizedBox(height: 12),
            const Row(
              crossAxisAlignment: CrossAxisAlignment.baseline,
              textBaseline: TextBaseline.alphabetic,
              children: [
                Text('\$29', style: TextStyle(color: Colors.white, fontSize: 48, fontWeight: FontWeight.w900)),
                SizedBox(width: 6),
                Text('/ MONTH', style: TextStyle(color: VoicyColors.gold, fontSize: 11, letterSpacing: 2)),
              ],
            ),
            Divider(color: VoicyColors.gold.withOpacity(0.2), height: 28),
            _goldFeature('50 hours of transcription/month'),
            _goldFeature('Highest accuracy'),
            _goldFeature('Advanced export & formatting'),
            _goldFeature('Custom vocabulary'),
            const SizedBox(height: 24),
            NeonBorderButton(label: 'SELECT PRO', glowColor: VoicyColors.neonCyan, width: double.infinity),
          ],
        ),
      ).animate().fadeIn(delay: 200.ms),
    );
  }

  Widget _enterprisePlan() {
    return GlassCard(
      borderRadius: 20,
      padding: const EdgeInsets.all(28),
      borderColor: VoicyColors.primary.withOpacity(0.3),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Text('Enterprise / এন্টারপ্রাইজ', style: TextStyle(color: VoicyColors.primary, fontWeight: FontWeight.bold, fontSize: 14, letterSpacing: 1.5)),
          const SizedBox(height: 12),
          const Row(
            crossAxisAlignment: CrossAxisAlignment.baseline,
            textBaseline: TextBaseline.alphabetic,
            children: [
              Text('Custom', style: TextStyle(color: Colors.white, fontSize: 40, fontWeight: FontWeight.w900)),
            ],
          ),
          const Divider(color: VoicyColors.glassBorder, height: 28),
          _terracottaFeature('Unlimited transcription'),
          _terracottaFeature('Dedicated account manager'),
          _terracottaFeature('API access'),
          _terracottaFeature('Custom integrations'),
          const SizedBox(height: 20),
          NeonBorderButton(label: 'CONTACT SALES', glowColor: VoicyColors.primary, width: double.infinity),
        ],
      ),
    );
  }

  Widget _feature(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          const Icon(Icons.check_circle_outline_rounded, color: VoicyColors.gold, size: 18),
          const SizedBox(width: 10),
          Expanded(child: Text(text, style: const TextStyle(color: VoicyColors.slate300, fontSize: 13))),
        ],
      ),
    );
  }

  Widget _goldFeature(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 7),
      child: Row(
        children: [
          const Icon(Icons.verified_rounded, color: VoicyColors.gold, size: 20),
          const SizedBox(width: 10),
          Expanded(child: Text(text, style: const TextStyle(color: VoicyColors.slate200, fontSize: 13))),
        ],
      ),
    );
  }

  Widget _terracottaFeature(String text) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          const Icon(Icons.check_circle_outline_rounded, color: VoicyColors.primary, size: 18),
          const SizedBox(width: 10),
          Expanded(child: Text(text, style: const TextStyle(color: VoicyColors.slate300, fontSize: 13))),
        ],
      ),
    );
  }
}
