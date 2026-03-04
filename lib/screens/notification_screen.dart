import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../theme/voicy_theme.dart';
import '../widgets/shared_widgets.dart';

class NotificationScreen extends StatelessWidget {
  final VoidCallback? onBack;

  const NotificationScreen({super.key, this.onBack});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: VoicyColors.cosmicBlack,
      body: CosmicBackground(
        child: SafeArea(
          child: Column(
            children: [
              _buildHeader(),
              _buildTabs(),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    _sectionLabel('Today'),
                    _notifCard(
                      icon: Icons.check_circle_rounded,
                      title: 'Transcription Complete',
                      body: 'Your 34-minute session "Client Meeting" has been transcribed with 98% accuracy.',
                      time: '2m ago',
                      type: 'success',
                      badge: 'NEW',
                    ).animate().fadeIn(delay: 0.ms).slideX(begin: -0.03),
                    _notifCard(
                      icon: Icons.translate_rounded,
                      title: 'Translation Ready',
                      body: 'Bengali translation of "Morning Reflection" is ready to view.',
                      time: '18m ago',
                      type: 'success',
                    ).animate().fadeIn(delay: 100.ms).slideX(begin: -0.03),
                    _notifCard(
                      icon: Icons.star_rounded,
                      title: 'Upgrade to Pro',
                      body: 'You\'ve used 80% of your monthly transcription hours. Upgrade for unlimited access.',
                      time: '1h ago',
                      type: 'action',
                      badge: 'ACTION',
                    ).animate().fadeIn(delay: 200.ms).slideX(begin: -0.03),
                    _alponaDivider(),
                    _sectionLabel('Yesterday'),
                    _notifCard(
                      icon: Icons.people_rounded,
                      title: 'Friend Joined Voicy',
                      body: 'Tanvir Ahmed accepted your referral and subscribed to Pro! You earned 1 month free.',
                      time: 'Yesterday',
                      type: 'success',
                    ).animate().fadeIn(delay: 300.ms).slideX(begin: -0.03),
                    _notifCard(
                      icon: Icons.download_rounded,
                      title: 'Export Downloaded',
                      body: '"Project Ideation" session exported as PDF successfully.',
                      time: 'Yesterday',
                      type: 'neutral',
                    ).animate().fadeIn(delay: 400.ms).slideX(begin: -0.03),
                    _alponaDivider(),
                    _sectionLabel('Earlier'),
                    _notifCard(
                      icon: Icons.security_rounded,
                      title: 'New Login Detected',
                      body: 'Sign-in from Linux · Dhaka, Bangladesh. If this was you, no action needed.',
                      time: '3 days ago',
                      type: 'neutral',
                    ).animate().fadeIn(delay: 500.ms).slideX(begin: -0.03),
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
      decoration: BoxDecoration(border: Border(bottom: BorderSide(color: VoicyColors.glassBorder))),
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
          const Text('Notifications', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 16)),
          const Spacer(),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              color: VoicyColors.primary.withOpacity(0.1),
              border: Border.all(color: VoicyColors.primary.withOpacity(0.3)),
            ),
            child: const Text('Mark all read', style: TextStyle(color: VoicyColors.primary, fontSize: 12, fontWeight: FontWeight.w600)),
          ),
        ],
      ),
    );
  }

  Widget _buildTabs() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Row(
        children: [
          _tab('All', true),
          const SizedBox(width: 8),
          _tab('Unread', false),
          const SizedBox(width: 8),
          _tab('System', false),
        ],
      ),
    );
  }

  Widget _tab(String label, bool active) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        color: active ? VoicyColors.primary.withOpacity(0.12) : Colors.transparent,
        border: Border.all(color: active ? VoicyColors.primary.withOpacity(0.4) : VoicyColors.glassBorder),
      ),
      child: Text(label, style: TextStyle(
        color: active ? VoicyColors.primary : VoicyColors.slate400,
        fontSize: 13, fontWeight: active ? FontWeight.w600 : FontWeight.normal,
      )),
    );
  }

  Widget _sectionLabel(String label) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 8, top: 4),
      child: Text(label.toUpperCase(), style: const TextStyle(color: VoicyColors.slate500, fontSize: 10, letterSpacing: 2, fontWeight: FontWeight.w600)),
    );
  }

  Widget _alponaDivider() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 12),
      child: Row(
        children: [
          Expanded(child: Container(height: 1, decoration: BoxDecoration(gradient: LinearGradient(colors: [Colors.transparent, VoicyColors.glassBorder])))),
          const SizedBox(width: 8),
          const Icon(Icons.diamond_rounded, color: VoicyColors.gold, size: 12),
          const SizedBox(width: 8),
          Expanded(child: Container(height: 1, decoration: BoxDecoration(gradient: LinearGradient(colors: [VoicyColors.glassBorder, Colors.transparent])))),
        ],
      ),
    );
  }

  Widget _notifCard({
    required IconData icon,
    required String title,
    required String body,
    required String time,
    required String type,
    String? badge,
  }) {
    final Color accent = type == 'success'
        ? VoicyColors.neonCyan
        : type == 'action'
            ? VoicyColors.primary
            : VoicyColors.slate500;

    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(14),
        color: VoicyColors.surfaceDark,
        border: Border(
          left: BorderSide(color: accent, width: 3),
          top: BorderSide(color: VoicyColors.glassBorder),
          right: BorderSide(color: VoicyColors.glassBorder),
          bottom: BorderSide(color: VoicyColors.glassBorder),
        ),
        boxShadow: [BoxShadow(color: accent.withOpacity(0.08), blurRadius: 12, offset: const Offset(-2, 0))],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.all(8),
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: accent.withOpacity(0.12),
            ),
            child: Icon(icon, color: accent, size: 18),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    Expanded(child: Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 14))),
                    if (badge != null)
                      Container(
                        padding: const EdgeInsets.symmetric(horizontal: 8, vertical: 3),
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(6),
                          color: accent.withOpacity(0.15),
                          border: Border.all(color: accent.withOpacity(0.3)),
                        ),
                        child: Text(badge, style: TextStyle(color: accent, fontSize: 9, fontWeight: FontWeight.bold, letterSpacing: 1)),
                      ),
                  ],
                ),
                const SizedBox(height: 4),
                Text(body, style: const TextStyle(color: VoicyColors.slate400, fontSize: 12, height: 1.5)),
                const SizedBox(height: 6),
                Text(time, style: const TextStyle(color: VoicyColors.slate500, fontSize: 11)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
