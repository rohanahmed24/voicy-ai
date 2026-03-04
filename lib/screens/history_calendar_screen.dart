import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../theme/voicy_theme.dart';
import '../widgets/shared_widgets.dart';

class HistoryCalendarScreen extends StatelessWidget {
  final VoidCallback? onBack;
  final ValueChanged<String>? onNavigate;

  const HistoryCalendarScreen({super.key, this.onBack, this.onNavigate});

  static const _month = 'জানুয়ারি ২০২৫';
  static const _days = ['Sun', 'Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat'];
  // days 1-31, Jan starts on Wednesday (index 3)
  static const _recordingDays = {2, 7, 8, 14, 15, 21, 22, 28};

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
                      const Text('Transcription History', style: TextStyle(color: Colors.white, fontSize: 32, fontWeight: FontWeight.w900, letterSpacing: -0.5)),
                      const SizedBox(height: 4),
                      const Text('View and manage your past recordings and transcriptions', style: TextStyle(color: VoicyColors.slate400, fontSize: 14)),
                      const SizedBox(height: 32),
                      _buildCalendar(),
                      const SizedBox(height: 24),
                      _buildRecentList(),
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
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
      decoration: BoxDecoration(border: Border(bottom: BorderSide(color: VoicyColors.glassBorder))),
      child: Row(
        children: [
          IconButton(
            onPressed: onBack,
            icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white, size: 18),
          ),
          const SizedBox(width: 8),
          const VoicyLogo(size: 24, color: VoicyColors.primary),
          const SizedBox(width: 10),
          const Text('Voicy', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18, letterSpacing: 1.5)),
          const SizedBox(width: 32),
          GestureDetector(onTap: () => onNavigate?.call('/dashboard'), child: _navItem('Dashboard', false)),
          const SizedBox(width: 24),
          GestureDetector(onTap: () => onNavigate?.call('/history'), child: _navItem('History', true)),
          const SizedBox(width: 24),
          GestureDetector(onTap: () => onNavigate?.call('/profile'), child: _navItem('Settings', false)),
          const Spacer(),
          Container(
            height: 36,
            width: 200,
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: VoicyColors.glassBorder),
              color: VoicyColors.glassLight,
            ),
            child: const Row(
              children: [
                SizedBox(width: 12),
                Icon(Icons.search, color: VoicyColors.slate400, size: 16),
                SizedBox(width: 6),
                Text('Search transcripts...', style: TextStyle(color: VoicyColors.slate500, fontSize: 12)),
              ],
            ),
          ),
          const SizedBox(width: 16),
          const CircleAvatar(radius: 18, backgroundColor: VoicyColors.surfaceDark, child: Icon(Icons.person, color: VoicyColors.slate300, size: 18)),
        ],
      ),
    );
  }

  Widget _navItem(String label, bool active) {
    return Column(
      children: [
        Text(label, style: TextStyle(
          color: active ? VoicyColors.primary : VoicyColors.slate300,
          fontSize: 13, fontWeight: active ? FontWeight.w600 : FontWeight.normal,
        )),
        if (active) Container(height: 2, width: 40, color: VoicyColors.primary, margin: const EdgeInsets.only(top: 3)),
      ],
    );
  }

  Widget _buildCalendar() {
    return Center(
      child: Container(
        constraints: const BoxConstraints(maxWidth: 560),
        child: Column(
          children: [
            // Month nav
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                IconButton(
                  icon: const Icon(Icons.chevron_left, color: VoicyColors.slate300),
                  onPressed: () {},
                ),
                Text(_month, style: const TextStyle(color: VoicyColors.gold, fontSize: 22, fontWeight: FontWeight.bold)),
                IconButton(
                  icon: const Icon(Icons.chevron_right, color: VoicyColors.slate300),
                  onPressed: () {},
                ),
              ],
            ),
            const SizedBox(height: 16),
            // Calendar grid
            GlassCard(
              borderRadius: 16,
              child: Column(
                children: [
                  // Day headers
                  GridView.count(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisCount: 7,
                    childAspectRatio: 1.5,
                    children: _days.map((d) => Center(
                      child: Text(d, style: const TextStyle(color: VoicyColors.slate400, fontSize: 12, fontWeight: FontWeight.w500)),
                    )).toList(),
                  ),
                  Divider(color: VoicyColors.glassBorder.withOpacity(0.5), height: 1),
                  const SizedBox(height: 8),
                  // Day cells — Jan starts Wednesday = 3 empty slots
                  GridView.count(
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisCount: 7,
                    childAspectRatio: 1.0,
                    children: [
                      // 3 empty cells (Wed start)
                      ...List.generate(3, (_) => const SizedBox()),
                      // Days 1-31
                      ...List.generate(31, (i) {
                        final day = i + 1;
                        final hasRecording = _recordingDays.contains(day);
                        final isSelected = day == 15;
                        return _dayCell(day, hasRecording: hasRecording, isSelected: isSelected);
                      }),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    ).animate().fadeIn(duration: 500.ms);
  }

  Widget _dayCell(int day, {bool hasRecording = false, bool isSelected = false}) {
    return GestureDetector(
      child: Container(
        margin: const EdgeInsets.all(2),
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(10),
          color: isSelected ? VoicyColors.primary.withOpacity(0.2) : Colors.transparent,
          border: isSelected ? Border.all(color: VoicyColors.primary, width: 1.5) : null,
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              '$day',
              style: TextStyle(
                color: isSelected ? VoicyColors.primary : VoicyColors.slate300,
                fontSize: 14,
                fontWeight: isSelected ? FontWeight.bold : FontWeight.normal,
              ),
            ),
            if (hasRecording)
              Container(
                width: 6, height: 6,
                margin: const EdgeInsets.only(top: 2),
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: VoicyColors.gold,
                  boxShadow: [BoxShadow(color: VoicyColors.gold, blurRadius: 6)],
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildRecentList() {
    final items = [
      {'title': 'Team Standup', 'date': 'Jan 22', 'duration': '08:45', 'lang': 'EN'},
      {'title': 'কবিতা পাঠ', 'date': 'Jan 21', 'duration': '03:10', 'lang': 'BN'},
      {'title': 'Client Presentation', 'date': 'Jan 15', 'duration': '34:12', 'lang': 'EN'},
      {'title': 'ব্যক্তিগত ডায়েরি', 'date': 'Jan 14', 'duration': '05:22', 'lang': 'BN'},
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Recent Recordings', style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.w700)),
        const SizedBox(height: 12),
        ...items.asMap().entries.map((e) {
          final item = e.value;
          final isBengali = item['lang'] == 'BN';
          return Container(
            margin: const EdgeInsets.only(bottom: 10),
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: VoicyColors.glassBorder),
              color: VoicyColors.surfaceDark,
            ),
            child: Row(
              children: [
                Container(
                  width: 36, height: 36,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: (isBengali ? VoicyColors.primary : VoicyColors.neonCyan).withOpacity(0.12),
                  ),
                  child: Icon(Icons.mic_rounded, color: isBengali ? VoicyColors.primary : VoicyColors.neonCyan, size: 18),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(item['title']!, style: const TextStyle(color: Colors.white, fontWeight: FontWeight.w500, fontSize: 14)),
                      Text(item['date']!, style: const TextStyle(color: VoicyColors.slate500, fontSize: 11)),
                    ],
                  ),
                ),
                Text(item['duration']!, style: TextStyle(color: isBengali ? VoicyColors.primary : VoicyColors.neonCyan, fontSize: 13, fontFamily: 'monospace')),
                const SizedBox(width: 10),
                const Icon(Icons.more_vert_rounded, color: VoicyColors.slate500, size: 18),
              ],
            ),
          ).animate().fadeIn(delay: (e.key * 100).ms).slideX(begin: -0.04);
        }),
      ],
    );
  }
}
