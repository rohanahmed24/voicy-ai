import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../theme/voicy_theme.dart';
import '../widgets/shared_widgets.dart';

class LibraryScreen extends StatelessWidget {
  final VoidCallback? onBack;
  final Function(String)? onSelectRecording;

  const LibraryScreen({super.key, this.onBack, this.onSelectRecording});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: VoicyColors.cosmicBlack,
      body: CosmicBackground(
        child: SafeArea(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildHeader(),
              _buildSearchBar(),
              Expanded(
                child: ListView(
                  padding: const EdgeInsets.all(16),
                  children: [
                    _sectionLabel('Pinned'),
                    const SizedBox(height: 8),
                    _folderCard('Jamdani Collection', '24 recordings', Icons.collections_bookmark_rounded, VoicyColors.gold, isPinned: true, onTap: () => onSelectRecording?.call('folder_1')),
                    _folderCard('কবিতা Archives', '12 recordings', Icons.auto_stories_rounded, VoicyColors.primary, isPinned: true, onTap: () => onSelectRecording?.call('folder_2')),
                    const SizedBox(height: 20),
                    _sectionLabel('All Folders'),
                    const SizedBox(height: 8),
                    _folderCard('Meeting Notes', '8 recordings', Icons.work_rounded, VoicyColors.neonCyan, onTap: () => onSelectRecording?.call('folder_3')),
                    _folderCard('Personal Diary', '31 recordings', Icons.book_rounded, VoicyColors.primaryLight, onTap: () => onSelectRecording?.call('folder_4')),
                    _folderCard('Research Material', '5 recordings', Icons.science_rounded, VoicyColors.gold, onTap: () => onSelectRecording?.call('folder_5')),
                    _folderCard('Language Practice', '17 recordings', Icons.translate_rounded, VoicyColors.neonCyan, onTap: () => onSelectRecording?.call('folder_6')),
                    _folderCard('Lectures', '9 recordings', Icons.school_rounded, VoicyColors.primary, onTap: () => onSelectRecording?.call('folder_7')),
                    const SizedBox(height: 20),
                    _sectionLabel('Recent Recordings'),
                    const SizedBox(height: 8),
                    _recordingRow('Conference Call EN/BN', 'Today, 09:34', '14:22', VoicyColors.primary, onTap: () => onSelectRecording?.call('rec_1')),
                    _recordingRow('আমার ভাবনা', 'Yesterday', '03:10', VoicyColors.neonCyan, onTap: () => onSelectRecording?.call('rec_2')),
                    _recordingRow('Team Standup', '2 days ago', '08:45', VoicyColors.gold, onTap: () => onSelectRecording?.call('rec_3')),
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
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 4),
      child: Row(
        children: [
          IconButton(
            onPressed: onBack,
            icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white, size: 20),
          ),
          const SizedBox(width: 8),
          const Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Library', style: TextStyle(color: Colors.white, fontSize: 28, fontWeight: FontWeight.w900)),
              Text('Jamdani Collection', style: TextStyle(color: VoicyColors.gold, fontSize: 13, letterSpacing: 2)),
            ],
          ),
          const Spacer(),
          Container(
            padding: const EdgeInsets.all(10),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              color: VoicyColors.primary.withOpacity(0.12),
              border: Border.all(color: VoicyColors.primary.withOpacity(0.3)),
            ),
            child: const Icon(Icons.add_rounded, color: VoicyColors.primary, size: 22),
          ),
        ],
      ),
    );
  }

  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
      child: Container(
        height: 44,
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: VoicyColors.glassBorder),
          color: VoicyColors.surfaceDark,
        ),
        child: const Row(
          children: [
            SizedBox(width: 12),
            Icon(Icons.search, color: VoicyColors.slate500, size: 20),
            SizedBox(width: 8),
            Text('Search your library...', style: TextStyle(color: VoicyColors.slate500, fontSize: 14)),
          ],
        ),
      ),
    );
  }

  Widget _sectionLabel(String label) {
    return Text(
      label.toUpperCase(),
      style: const TextStyle(color: VoicyColors.slate500, fontSize: 11, letterSpacing: 2, fontWeight: FontWeight.w600),
    );
  }

  Widget _folderCard(String title, String subtitle, IconData icon, Color color, {bool isPinned = false, VoidCallback? onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 10),
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: color.withOpacity(0.2)),
          color: VoicyColors.surfaceDark,
          boxShadow: isPinned
              ? [BoxShadow(color: color.withOpacity(0.15), blurRadius: 16)]
              : null,
        ),
        child: Row(
          children: [
            Container(
              width: 44, height: 44,
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(12),
                color: color.withOpacity(0.15),
                border: Border.all(color: color.withOpacity(0.3)),
              ),
              child: Icon(icon, color: color, size: 22),
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w600, fontSize: 15)),
                  const SizedBox(height: 2),
                  Text(subtitle, style: const TextStyle(color: VoicyColors.slate500, fontSize: 12)),
                ],
              ),
            ),
            if (isPinned)
              Icon(Icons.push_pin_rounded, color: color.withOpacity(0.6), size: 16),
            const SizedBox(width: 8),
            const Icon(Icons.chevron_right_rounded, color: VoicyColors.slate500, size: 20),
          ],
        ),
      ),
    ).animate().fadeIn(duration: 400.ms).slideX(begin: -0.05, end: 0);
  }

  Widget _recordingRow(String title, String date, String duration, Color color, {VoidCallback? onTap}) {
    return GestureDetector(
      onTap: onTap,
      child: Container(
        margin: const EdgeInsets.only(bottom: 8),
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 12),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(12),
          color: VoicyColors.surfaceDark,
          border: Border.all(color: VoicyColors.glassBorder),
        ),
        child: Row(
          children: [
            Container(
              width: 36, height: 36,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: color.withOpacity(0.1),
              ),
              child: Icon(Icons.play_arrow_rounded, color: color, size: 20),
            ),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(title, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w500, fontSize: 14)),
                  Text(date, style: const TextStyle(color: VoicyColors.slate500, fontSize: 11)),
                ],
              ),
            ),
            Text(duration, style: TextStyle(color: color, fontSize: 12, fontFamily: 'monospace')),
            const SizedBox(width: 10),
            const Icon(Icons.more_vert_rounded, color: VoicyColors.slate500, size: 18),
          ],
        ),
      ),
    );
  }
}
