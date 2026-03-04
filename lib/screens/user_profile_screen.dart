import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../theme/voicy_theme.dart';
import '../widgets/shared_widgets.dart';

class UserProfileScreen extends StatelessWidget {
  final VoidCallback? onBack;
  final ValueChanged<String>? onNavigate;

  const UserProfileScreen({super.key, this.onBack, this.onNavigate});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: VoicyColors.cosmicBlack,
      body: CosmicBackground(
        child: SafeArea(
          child: SingleChildScrollView(
            child: Column(
              children: [
                _buildHeader(),
                _buildHeroSection(),
                _buildStats(),
                _buildAlponaDivider(),
                _buildProfileDetails(),
                _buildAlponaDivider(),
                _buildActions(),
                const SizedBox(height: 40),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      color: VoicyColors.surfaceDark.withOpacity(0.8),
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
          const SizedBox(width: 24),
          GestureDetector(onTap: () => onNavigate?.call('/dashboard'), child: _navLink('Dashboard', false)),
          const SizedBox(width: 16),
          GestureDetector(onTap: () => onNavigate?.call('/profile'), child: _navLink('Profile', true)),
          const SizedBox(width: 16),
          GestureDetector(onTap: () => onNavigate?.call('/profile'), child: _navLink('Settings', false)),
          const Spacer(),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 7),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(8),
              color: VoicyColors.primary,
              boxShadow: [BoxShadow(color: VoicyColors.primary.withOpacity(0.4), blurRadius: 12)],
            ),
            child: const Text('Upgrade Pro', style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.bold)),
          ),
        ],
      ),
    );
  }

  Widget _navLink(String label, bool active) {
    return Column(
      children: [
        Text(label, style: TextStyle(
          color: active ? VoicyColors.primary : VoicyColors.slate400,
          fontSize: 13, fontWeight: active ? FontWeight.bold : FontWeight.normal,
        )),
        if (active) Container(height: 2, width: 36, color: VoicyColors.primary, margin: const EdgeInsets.only(top: 2)),
      ],
    );
  }

  Widget _buildHeroSection() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.symmetric(vertical: 40),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [VoicyColors.primary.withOpacity(0.08), Colors.transparent],
        ),
      ),
      child: Column(
        children: [
          // Terracotta-framed avatar
          Stack(
            alignment: Alignment.center,
            children: [
              // outer gold ring glow
              Container(
                width: 110, height: 110,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  gradient: const SweepGradient(
                    colors: [VoicyColors.gold, VoicyColors.primary, VoicyColors.gold],
                  ),
                  boxShadow: [BoxShadow(color: VoicyColors.primary.withOpacity(0.5), blurRadius: 24)],
                ),
              ),
              // avatar
              const CircleAvatar(
                radius: 50,
                backgroundColor: VoicyColors.surfaceDark,
                child: Icon(Icons.person_rounded, color: VoicyColors.primary, size: 44),
              ),
              // Premium badge
              Positioned(
                bottom: 4, right: 4,
                child: Container(
                  width: 28, height: 28,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: VoicyColors.gold,
                    border: Border.all(color: VoicyColors.cosmicBlack, width: 2),
                  ),
                  child: const Icon(Icons.star_rounded, color: Colors.black, size: 16),
                ),
              ),
            ],
          ).animate().scale(begin: const Offset(0.85, 0.85), duration: 500.ms),
          const SizedBox(height: 16),
          const Text('Cosmic User', style: TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.w900)),
          const SizedBox(height: 4),
          const Text('cosmic.user@voicy.ai', style: TextStyle(color: VoicyColors.slate400, fontSize: 13)),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              gradient: const LinearGradient(colors: [Color(0xFF2A1E00), Color(0xFF1C1500)]),
              border: Border.all(color: VoicyColors.gold.withOpacity(0.5)),
            ),
            child: const Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.workspace_premium_rounded, color: VoicyColors.gold, size: 14),
                SizedBox(width: 6),
                Text('Pro Member', style: TextStyle(color: VoicyColors.gold, fontSize: 12, fontWeight: FontWeight.bold, letterSpacing: 1)),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildStats() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Row(
        children: [
          Expanded(child: _statCard('126', 'Recordings', VoicyColors.primary)),
          const SizedBox(width: 12),
          Expanded(child: _statCard('48h', 'Transcribed', VoicyColors.neonCyan)),
          const SizedBox(width: 12),
          Expanded(child: _statCard('3', 'Referrals', VoicyColors.gold)),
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

  Widget _buildAlponaDivider() {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 24, horizontal: 24),
      child: Row(
        children: [
          Expanded(child: Container(height: 2, decoration: BoxDecoration(gradient: LinearGradient(colors: [Colors.transparent, VoicyColors.glassBorder])))),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 12),
            child: const Text('❖', style: TextStyle(color: VoicyColors.slate500, fontSize: 14)),
          ),
          Expanded(child: Container(height: 2, decoration: BoxDecoration(gradient: LinearGradient(colors: [VoicyColors.glassBorder, Colors.transparent])))),
        ],
      ),
    );
  }

  Widget _buildProfileDetails() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: GlassCard(
        borderRadius: 16,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text('Profile Details', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w700, fontSize: 15)),
            const SizedBox(height: 16),
            _detailRow(Icons.person_outline_rounded, 'Name', 'Cosmic User'),
            _detailRow(Icons.email_outlined, 'Email', 'cosmic.user@voicy.ai'),
            _detailRow(Icons.language_rounded, 'Primary Language', 'Bengali / English'),
            _detailRow(Icons.calendar_today_rounded, 'Member Since', 'November 2023'),
            _detailRow(Icons.storage_rounded, 'Storage Used', '2.4 GB of 10 GB'),
          ],
        ),
      ),
    );
  }

  Widget _detailRow(IconData icon, String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 10),
      child: Row(
        children: [
          Icon(icon, color: VoicyColors.primary, size: 18),
          const SizedBox(width: 12),
          Text(label, style: const TextStyle(color: VoicyColors.slate400, fontSize: 13)),
          const Spacer(),
          Text(value, style: const TextStyle(color: Colors.white, fontSize: 13, fontWeight: FontWeight.w500)),
        ],
      ),
    );
  }

  Widget _buildActions() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Column(
        children: [
          _actionRow(Icons.edit_rounded, 'Edit Profile', VoicyColors.primary),
          const SizedBox(height: 10),
          _actionRow(Icons.lock_rounded, 'Change Password', VoicyColors.slate400),
          const SizedBox(height: 10),
          _actionRow(Icons.logout_rounded, 'Sign Out', VoicyColors.slate500),
        ],
      ),
    );
  }

  Widget _actionRow(IconData icon, String label, Color color) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: VoicyColors.glassBorder),
        color: VoicyColors.surfaceDark,
      ),
      child: Row(
        children: [
          Icon(icon, color: color, size: 20),
          const SizedBox(width: 14),
          Text(label, style: TextStyle(color: color == VoicyColors.primary ? Colors.white : color, fontSize: 14, fontWeight: FontWeight.w500)),
          const Spacer(),
          const Icon(Icons.chevron_right_rounded, color: Color(0xFF475569), size: 20),
        ],
      ),
    );
  }
}
