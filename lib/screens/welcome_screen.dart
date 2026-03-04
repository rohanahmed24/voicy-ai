import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../theme/voicy_theme.dart';
import '../widgets/shared_widgets.dart';

class WelcomeScreen extends StatelessWidget {
  final VoidCallback? onGetStarted;

  const WelcomeScreen({super.key, this.onGetStarted});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: CosmicBackground(
        child: SafeArea(
          child: Column(
            children: [
              // Top Nav
              Padding(
                padding: const EdgeInsets.symmetric(horizontal: 32, vertical: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    Row(
                      children: [
                        const VoicyLogo(size: 28, color: Colors.white),
                        const SizedBox(width: 12),
                        const Text(
                          'Voicy',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 22,
                            fontWeight: FontWeight.w800,
                            letterSpacing: 2,
                          ),
                        ),
                      ],
                    ),
                    Row(
                      children: [
                        _navLink('Features'),
                        const SizedBox(width: 24),
                        _navLink('Pricing'),
                        const SizedBox(width: 24),
                        _navLink('About'),
                        const SizedBox(width: 20),
                        _loginButton(),
                      ],
                    ),
                  ],
                ),
              ),

              // Decorative top border line
              Container(
                height: 1,
                decoration: BoxDecoration(
                  gradient: LinearGradient(colors: [
                    Colors.transparent,
                    VoicyColors.gold.withOpacity(0.3),
                    Colors.transparent,
                  ]),
                ),
              ),

              // Hero Content
              Expanded(
                child: Center(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      // Glowing Alpona radial backdrop
                      Stack(
                        alignment: Alignment.center,
                        children: [
                          Container(
                            width: 500,
                            height: 400,
                            decoration: BoxDecoration(
                              gradient: RadialGradient(
                                colors: [
                                  VoicyColors.gold.withOpacity(0.08),
                                  Colors.transparent,
                                ],
                              ),
                            ),
                          ),
                          Column(
                            children: [
                              const GoldGradientText(
                                'কথা সোনার মুকুট',
                                fontSize: 72,
                                fontWeight: FontWeight.w900,
                                textAlign: TextAlign.center,
                              ).animate().fadeIn(duration: 800.ms).slideY(begin: 0.3, end: 0),
                              const SizedBox(height: 16),
                              // Decorative dividers
                              Row(
                                mainAxisAlignment: MainAxisAlignment.center,
                                children: [
                                  Container(
                                    width: 80,
                                    height: 1,
                                    decoration: BoxDecoration(
                                      gradient: LinearGradient(colors: [
                                        Colors.transparent,
                                        VoicyColors.gold.withOpacity(0.6),
                                      ]),
                                    ),
                                  ),
                                  const SizedBox(width: 12),
                                  const Icon(Icons.star, color: VoicyColors.gold, size: 14),
                                  const SizedBox(width: 12),
                                  Container(
                                    width: 80,
                                    height: 1,
                                    decoration: BoxDecoration(
                                      gradient: LinearGradient(colors: [
                                        VoicyColors.gold.withOpacity(0.6),
                                        Colors.transparent,
                                      ]),
                                    ),
                                  ),
                                ],
                              ),
                              const SizedBox(height: 16),
                              const Text(
                                'Speech is a Golden Crown',
                                style: TextStyle(
                                  color: VoicyColors.slate300,
                                  fontSize: 18,
                                  letterSpacing: 8,
                                  fontWeight: FontWeight.w300,
                                ),
                                textAlign: TextAlign.center,
                              ).animate().fadeIn(delay: 300.ms),
                              const SizedBox(height: 60),
                              GestureDetector(
                                onTap: onGetStarted,
                                child: Container(
                                  height: 56,
                                  padding: const EdgeInsets.symmetric(horizontal: 48),
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(14),
                                    border: Border.all(color: VoicyColors.primary, width: 1.5),
                                    color: VoicyColors.primary.withOpacity(0.08),
                                    boxShadow: [
                                      BoxShadow(
                                        color: VoicyColors.primary.withOpacity(0.4),
                                        blurRadius: 20,
                                      ),
                                    ],
                                  ),
                                  child: const Center(
                                    child: Text(
                                      'GET STARTED',
                                      style: TextStyle(
                                        color: Colors.white,
                                        fontSize: 15,
                                        fontWeight: FontWeight.bold,
                                        letterSpacing: 4,
                                      ),
                                    ),
                                  ),
                                ),
                              ).animate().fadeIn(delay: 500.ms).scale(begin: const Offset(0.9, 0.9)),
                            ],
                          ),
                        ],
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

  Widget _navLink(String label) {
    return Text(
      label.toUpperCase(),
      style: const TextStyle(
        color: Color(0xCCFFFFFF),
        fontSize: 12,
        letterSpacing: 3,
        fontWeight: FontWeight.w500,
      ),
    );
  }

  Widget _loginButton() {
    return Container(
      height: 40,
      padding: const EdgeInsets.symmetric(horizontal: 24),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.white.withOpacity(0.2)),
        color: Colors.white.withOpacity(0.05),
      ),
      child: const Center(
        child: Text(
          'LOG IN',
          style: TextStyle(
            color: Colors.white,
            fontSize: 12,
            fontWeight: FontWeight.bold,
            letterSpacing: 2,
          ),
        ),
      ),
    );
  }
}
