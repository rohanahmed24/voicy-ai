import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../theme/voicy_theme.dart';
import '../widgets/shared_widgets.dart';

class ReferFriendScreen extends StatelessWidget {
  final VoidCallback? onBack;

  const ReferFriendScreen({super.key, this.onBack});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: VoicyColors.cosmicBlack,
      body: CosmicBackground(
        child: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(24),
            child: Column(
              children: [
                Align(
                  alignment: Alignment.centerLeft,
                  child: IconButton(
                    onPressed: onBack,
                    icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white, size: 20),
                  ),
                ),
                const SizedBox(height: 12),
                // Gold header banner
                Container(
                  width: double.infinity,
                  padding: const EdgeInsets.all(32),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(20),
                    gradient: const LinearGradient(
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                      colors: [Color(0xFF2A1E00), Color(0xFF1C1500)],
                    ),
                    border: Border.all(color: VoicyColors.gold.withOpacity(0.4), width: 1.5),
                    boxShadow: [BoxShadow(color: VoicyColors.gold.withOpacity(0.12), blurRadius: 40)],
                  ),
                  child: Column(
                    children: [
                      Container(
                        width: 80, height: 80,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          gradient: const RadialGradient(colors: [VoicyColors.gold, Color(0xFF8B6914)]),
                          boxShadow: [BoxShadow(color: VoicyColors.gold.withOpacity(0.4), blurRadius: 24)],
                        ),
                        child: const Icon(Icons.card_giftcard_rounded, color: Colors.white, size: 40),
                      ).animate().scale(begin: const Offset(0.8, 0.8)).fadeIn(),
                      const SizedBox(height: 20),
                      const GoldGradientText('Refer & Earn Gold', fontSize: 32, textAlign: TextAlign.center),
                      const SizedBox(height: 12),
                      const Text(
                        'Share Voicy with friends and earn golden rewards for every subscription they activate.',
                        style: TextStyle(color: VoicyColors.slate300, fontSize: 14, height: 1.6),
                        textAlign: TextAlign.center,
                      ),
                    ],
                  ),
                ).animate().fadeIn(duration: 600.ms),

                const SizedBox(height: 24),

                // Reward tiers
                Row(
                  children: [
                    Expanded(child: _rewardTile('1', 'Friend', Icons.person_rounded, VoicyColors.slate400, '+1 month')),
                    const SizedBox(width: 12),
                    Expanded(child: _rewardTile('5', 'Friends', Icons.group_rounded, VoicyColors.primary, '+6 months')),
                    const SizedBox(width: 12),
                    Expanded(child: _rewardTile('10', 'Friends', Icons.groups_rounded, VoicyColors.gold, 'Free year!')),
                  ],
                ),

                const SizedBox(height: 24),

                // Referral Code Block
                GlassCard(
                  borderRadius: 16,
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      const Text('Your Referral Code', style: TextStyle(color: VoicyColors.slate400, fontSize: 12, letterSpacing: 2)),
                      const SizedBox(height: 12),
                      Container(
                        padding: const EdgeInsets.all(16),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(12),
                          border: Border.all(color: VoicyColors.gold.withOpacity(0.3)),
                          color: VoicyColors.gold.withOpacity(0.05),
                        ),
                        child: Row(
                          mainAxisAlignment: MainAxisAlignment.spaceBetween,
                          children: [
                            const Text(
                              'VOICY-GOLDEN-XK9',
                              style: TextStyle(
                                color: VoicyColors.gold,
                                fontSize: 20,
                                fontWeight: FontWeight.w900,
                                letterSpacing: 3,
                                fontFamily: 'monospace',
                              ),
                            ),
                            Icon(Icons.copy_rounded, color: VoicyColors.gold.withOpacity(0.7), size: 22),
                          ],
                        ),
                      ),
                      const SizedBox(height: 16),
                      SizedBox(
                        width: double.infinity,
                        child: FilledButton.icon(
                          style: FilledButton.styleFrom(
                            backgroundColor: VoicyColors.primary,
                            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                            padding: const EdgeInsets.symmetric(vertical: 14),
                          ),
                          onPressed: () {},
                          icon: const Icon(Icons.share_rounded, size: 18),
                          label: const Text('Share with Friends', style: TextStyle(letterSpacing: 1, fontWeight: FontWeight.bold)),
                        ),
                      ),
                    ],
                  ),
                ),

                const SizedBox(height: 24),

                // Stats
                Row(
                  children: [
                    Expanded(child: _statCard('3', 'Referred', VoicyColors.primary)),
                    const SizedBox(width: 12),
                    Expanded(child: _statCard('2', 'Active', VoicyColors.neonCyan)),
                    const SizedBox(width: 12),
                    Expanded(child: _statCard('2 mo', 'Earned', VoicyColors.gold)),
                  ],
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _rewardTile(String count, String label, IconData icon, Color color, String reward) {
    return GlassCard(
      padding: const EdgeInsets.all(14),
      borderRadius: 14,
      borderColor: color.withOpacity(0.2),
      child: Column(
        children: [
          Icon(icon, color: color, size: 28),
          const SizedBox(height: 6),
          Text(count, style: TextStyle(color: color, fontSize: 22, fontWeight: FontWeight.w900)),
          Text(label, style: const TextStyle(color: VoicyColors.slate500, fontSize: 10)),
          const SizedBox(height: 6),
          Text(reward, style: TextStyle(color: color, fontSize: 11, fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }

  Widget _statCard(String value, String label, Color color) {
    return GlassCard(
      padding: const EdgeInsets.symmetric(vertical: 20),
      borderRadius: 14,
      borderColor: color.withOpacity(0.2),
      child: Column(
        children: [
          Text(value, style: TextStyle(color: color, fontSize: 28, fontWeight: FontWeight.w900)),
          const SizedBox(height: 4),
          Text(label, style: const TextStyle(color: VoicyColors.slate500, fontSize: 12)),
        ],
      ),
    );
  }
}
