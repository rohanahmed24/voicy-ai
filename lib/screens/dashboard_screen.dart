import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../theme/voicy_theme.dart';
import '../widgets/shared_widgets.dart';

class DashboardScreen extends StatelessWidget {
  final VoidCallback? onRecord;
  final ValueChanged<String>? onNavigate;

  const DashboardScreen({super.key, this.onRecord, this.onNavigate});

  @override
  Widget build(BuildContext context) {
    final isWide = MediaQuery.of(context).size.width > 800;

    return Scaffold(
      backgroundColor: VoicyColors.cosmicBlack,
      body: CosmicBackground(
        child: SafeArea(
          child: isWide ? _buildDesktopLayout(context) : _buildMobileLayout(context),
        ),
      ),
    );
  }

  Widget _buildDesktopLayout(BuildContext context) {
    return Row(
      children: [
        _buildSidebar(context),
        Expanded(child: _buildMainContent(context)),
      ],
    );
  }

  Widget _buildMobileLayout(BuildContext context) {
    return Column(
      children: [
        _buildTopBar(context),
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(20),
            child: _buildCardContent(context),
          ),
        ),
        _buildBottomNav(),
      ],
    );
  }

  Widget _buildSidebar(BuildContext context) {
    return Container(
      width: 260,
      decoration: BoxDecoration(
        border: Border(right: BorderSide(color: VoicyColors.glassBorder)),
        color: VoicyColors.surfaceDark.withOpacity(0.5),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Logo area
          Padding(
            padding: const EdgeInsets.all(24),
            child: Row(
              children: [
                const VoicyLogo(size: 26, color: VoicyColors.primary),
                const SizedBox(width: 12),
                const Text('Voicy', style: TextStyle(
                  color: Colors.white, fontSize: 20, fontWeight: FontWeight.bold, letterSpacing: 2,
                )),
              ],
            ),
          ),
          const Divider(color: VoicyColors.glassBorder, height: 1),
          const SizedBox(height: 20),
          // User
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16),
            child: Row(
              children: [
                CircleAvatar(
                  radius: 22,
                  backgroundColor: VoicyColors.primary.withOpacity(0.2),
                  child: const Icon(Icons.person, color: VoicyColors.primary, size: 22),
                ),
                const SizedBox(width: 12),
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    const Text('Cosmic User', style: TextStyle(color: Colors.white, fontWeight: FontWeight.w600)),
                    Text('Premium Plan', style: TextStyle(color: VoicyColors.slate400, fontSize: 12)),
                  ],
                ),
              ],
            ),
          ),
          const SizedBox(height: 24),
          _sidebarItem(Icons.home_rounded, 'Dashboard', isActive: true, onTap: () => onNavigate?.call('/dashboard')),
          _sidebarItem(Icons.description_rounded, 'Transcriptions', onTap: () => onNavigate?.call('/history')),
          _sidebarItem(Icons.mic_rounded, 'Microphone', onTap: () => onNavigate?.call('/live-transcription')),
          _sidebarItem(Icons.folder_rounded, 'Library', onTap: () => onNavigate?.call('/library')),
          _sidebarItem(Icons.translate_rounded, 'Translation', onTap: () => onNavigate?.call('/live-translation')),
          _sidebarItem(Icons.people_rounded, 'Speaker Profiles', onTap: () => onNavigate?.call('/speaker-profile')),
          _sidebarItem(Icons.card_giftcard_rounded, 'Refer a Friend', onTap: () => onNavigate?.call('/refer-friend')),
          _sidebarItem(Icons.help_outline_rounded, 'Support', onTap: () => onNavigate?.call('/support')),
          _sidebarItem(Icons.settings_rounded, 'Settings', onTap: () => onNavigate?.call('/profile')),
        ],
      ),
    );
  }

  Widget _sidebarItem(IconData icon, String label, {bool isActive = false, VoidCallback? onTap}) {
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 12, vertical: 2),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(12),
        color: isActive ? VoicyColors.primary.withOpacity(0.15) : Colors.transparent,
        border: Border.all(
          color: isActive ? VoicyColors.primary.withOpacity(0.3) : Colors.transparent,
        ),
      ),
      child: ListTile(
        onTap: onTap,
        leading: Icon(icon, color: isActive ? VoicyColors.primary : VoicyColors.slate400, size: 20),
        title: Text(
          label,
          style: TextStyle(
            color: isActive ? VoicyColors.primary : VoicyColors.slate300,
            fontWeight: isActive ? FontWeight.w600 : FontWeight.normal,
            fontSize: 14,
          ),
        ),
        dense: true,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      ),
    );
  }

  Widget _buildMainContent(BuildContext context) {
    return Column(
      children: [
        _buildTopBar(context),
        Expanded(
          child: SingleChildScrollView(
            padding: const EdgeInsets.all(32),
            child: _buildCardContent(context),
          ),
        ),
      ],
    );
  }

  Widget _buildTopBar(BuildContext context) {
    return Container(
      height: 64,
      padding: const EdgeInsets.symmetric(horizontal: 24),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: VoicyColors.glassBorder)),
        color: Colors.black.withOpacity(0.2),
      ),
      child: Row(
        children: [
          Expanded(
            child: Container(
              height: 40,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: VoicyColors.glassBorder),
                color: VoicyColors.glassLight,
              ),
              child: const Row(
                children: [
                  SizedBox(width: 12),
                  Icon(Icons.search, color: VoicyColors.slate400, size: 20),
                  SizedBox(width: 8),
                  Text('Search transcriptions...', style: TextStyle(color: VoicyColors.slate500, fontSize: 14)),
                ],
              ),
            ),
          ),
          const SizedBox(width: 16),
          GestureDetector(
            onTap: () => onNavigate?.call('/notifications'),
            child: Container(
              width: 40, height: 40,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: VoicyColors.glassBorder),
                color: VoicyColors.glassLight,
              ),
              child: const Icon(Icons.notifications_outlined, color: VoicyColors.slate300, size: 20),
            ),
          ),
          const SizedBox(width: 12),
          GestureDetector(
            onTap: onRecord,
            child: Container(
              height: 40,
              padding: const EdgeInsets.symmetric(horizontal: 20),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: VoicyColors.primary,
                boxShadow: [BoxShadow(color: VoicyColors.primary.withOpacity(0.4), blurRadius: 16)],
              ),
              child: const Row(
                children: [
                  Icon(Icons.add, color: Colors.white, size: 18),
                  SizedBox(width: 6),
                  Text('New Record', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 13)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCardContent(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Welcome to Voicy', style: TextStyle(
          color: Colors.white, fontSize: 36, fontWeight: FontWeight.w900, letterSpacing: -0.5,
        )).animate().fadeIn(duration: 600.ms),
        const SizedBox(height: 8),
        const Text('AI-powered voice transcription with cosmic precision', style: TextStyle(
          color: VoicyColors.slate400, fontSize: 16,
        )),
        const SizedBox(height: 32),

        // Hero Microphone Card
        GlassCard(
          borderRadius: 24,
          padding: const EdgeInsets.all(48),
          child: Column(
            children: [
              Stack(
                alignment: Alignment.center,
                children: [
                  Container(
                    width: 160, height: 160,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      gradient: RadialGradient(colors: [
                        VoicyColors.primary.withOpacity(0.25),
                        Colors.transparent,
                      ]),
                    ),
                  ),
                  GestureDetector(
                    onTap: onRecord,
                    child: Container(
                      width: 96, height: 120,
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(48),
                        gradient: const LinearGradient(
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                          colors: [VoicyColors.primary, Color(0xFF8B3010)],
                        ),
                        boxShadow: [
                          BoxShadow(color: VoicyColors.primary.withOpacity(0.6), blurRadius: 32),
                        ],
                        border: Border.all(color: VoicyColors.primary.withOpacity(0.5), width: 2),
                      ),
                      child: const Icon(Icons.mic_rounded, color: Colors.white, size: 52),
                    ).animate(onPlay: (c) => c.repeat(reverse: true)).scale(
                      begin: const Offset(1, 1), end: const Offset(1.05, 1.05), duration: 2.seconds,
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 24),
              const WaveformWidget(
                primaryColor: VoicyColors.gold,
                height: 48,
                barCount: 24,
              ),
              const SizedBox(height: 20),
              const Text('Ready to Record', style: TextStyle(
                color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold,
              )),
              const SizedBox(height: 8),
              const Text(
                'Tap the microphone to start transcribing your cosmic thoughts.',
                style: TextStyle(color: VoicyColors.slate400, fontSize: 14),
                textAlign: TextAlign.center,
              ),
            ],
          ),
        ).animate().fadeIn(delay: 200.ms),

        const SizedBox(height: 32),
        const Text('Recent Transcriptions', style: TextStyle(
          color: Colors.white, fontSize: 20, fontWeight: FontWeight.w700,
        )),
        const SizedBox(height: 16),

        // Recent Cards
        LayoutBuilder(builder: (context, constraints) {
          final cols = constraints.maxWidth > 600 ? 3 : 1;
          return Wrap(
            spacing: 16,
            runSpacing: 16,
            children: [
              GestureDetector(
                onTap: () => onNavigate?.call('/ai-insights'),
                child: _transcriptionCard('Morning Reflection', 'Exploring the depths of the cosmic void while sipping chai...', 'English', '03:45', '2 mins ago', VoicyColors.primary, Icons.graphic_eq),
              ),
              GestureDetector(
                onTap: () => onNavigate?.call('/ai-insights'),
                child: _transcriptionCard('Cosmic Poetry', 'মহাজাগতিক শূন্যতার মাঝে একাকীত্ব...', 'Bengali', '01:20', '1 hour ago', VoicyColors.neonCyan, Icons.translate_rounded),
              ),
              GestureDetector(
                onTap: () => onNavigate?.call('/ai-insights'),
                child: _transcriptionCard('Project Ideation', 'Integrating neon borders with terracotta primary color requires balance.', 'English', '12:05', 'Yesterday', VoicyColors.primary, Icons.library_music_rounded),
              ),
            ].map((w) => SizedBox(width: cols == 3 ? (constraints.maxWidth - 32) / 3 : double.infinity, child: w)).toList(),
          );
        }),
      ],
    );
  }

  Widget _transcriptionCard(String title, String preview, String lang, String duration, String time, Color accentColor, IconData icon) {
    return GlassCard(
      padding: const EdgeInsets.all(20),
      borderRadius: 16,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(10),
                  color: accentColor.withOpacity(0.15),
                ),
                child: Icon(icon, color: accentColor, size: 20),
              ),
              const Spacer(),
              Text(time, style: const TextStyle(color: VoicyColors.slate500, fontSize: 12)),
            ],
          ),
          const SizedBox(height: 12),
          Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 15)),
          const SizedBox(height: 6),
          Text(preview, style: const TextStyle(color: VoicyColors.slate400, fontSize: 13), maxLines: 2, overflow: TextOverflow.ellipsis),
          const SizedBox(height: 12),
          Divider(color: VoicyColors.glassBorder, height: 1),
          const SizedBox(height: 10),
          Row(
            children: [
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(6),
                  color: accentColor.withOpacity(0.1),
                ),
                child: Text(lang, style: TextStyle(color: accentColor, fontSize: 11, fontWeight: FontWeight.bold)),
              ),
              const Spacer(),
              Text(duration, style: const TextStyle(color: VoicyColors.slate400, fontSize: 12)),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildBottomNav() {
    return Container(
      height: 60,
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: VoicyColors.glassBorder)),
        color: VoicyColors.surfaceDark.withOpacity(0.9),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceAround,
        children: [
          _bottomNavItem(Icons.home_rounded, 'Home', isActive: true, onTap: () => onNavigate?.call('/dashboard')),
          _bottomNavItem(Icons.mic_rounded, 'Record', onTap: onRecord),
          _bottomNavItem(Icons.folder_rounded, 'Library', onTap: () => onNavigate?.call('/library')),
          _bottomNavItem(Icons.person_rounded, 'Profile', onTap: () => onNavigate?.call('/profile')),
        ],
      ),
    );
  }

  Widget _bottomNavItem(IconData icon, String label, {bool isActive = false, VoidCallback? onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Icon(icon, color: isActive ? VoicyColors.primary : VoicyColors.slate500, size: 22),
          const SizedBox(height: 2),
          Text(label, style: TextStyle(
            color: isActive ? VoicyColors.primary : VoicyColors.slate500, fontSize: 10,
          )),
        ],
      ),
    );
  }
}
