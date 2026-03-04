import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import '../theme/voicy_theme.dart';
import '../widgets/shared_widgets.dart';

class SupportChatScreen extends StatelessWidget {
  final VoidCallback? onBack;

  const SupportChatScreen({super.key, this.onBack});

  static const _messages = [
    {'from': 'agent', 'text': 'আস-সালামু আলাইকুম! Welcome to Voicy Support. How can I help you today? / আমি আপনাকে কীভাবে সাহায্য করতে পারি?', 'time': '10:01'},
    {'from': 'user', 'text': 'Hi! I\'m having trouble with the Bengali diacritics in my transcriptions. Some characters look incorrect.', 'time': '10:02'},
    {'from': 'agent', 'text': 'Thank you for letting us know. This is a known issue with certain microphone input rates. Could you share a sample recording so we can investigate?', 'time': '10:03'},
    {'from': 'user', 'text': 'Sure, I\'ve attached a 2-minute clip. The issue happens especially with "ক্ষ" and "জ্ঞ" clusters.', 'time': '10:04'},
    {'from': 'agent', 'text': 'Excellent, thank you! Our AI team will review within 24 hours. In the meantime, try enabling "High-fidelity mode" in Settings → Audio.', 'time': '10:05'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: VoicyColors.cosmicBlack,
      body: CosmicBackground(
        child: SafeArea(
          child: Center(
            child: Container(
              constraints: const BoxConstraints(maxWidth: 900),
              margin: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                color: VoicyColors.surfaceDark.withOpacity(0.7),
                border: Border.all(color: VoicyColors.gold.withOpacity(0.2)),
                boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.4), blurRadius: 40)],
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: Column(
                  children: [
                    _buildChatHeader(),
                    Expanded(
                      child: ListView.builder(
                        padding: const EdgeInsets.all(20),
                        itemCount: _messages.length,
                        itemBuilder: (context, index) {
                          final m = _messages[index];
                          return _messageBubble(
                            text: m['text']!,
                            time: m['time']!,
                            isUser: m['from'] == 'user',
                          ).animate().fadeIn(delay: (index * 100).ms).slideY(begin: 0.05, end: 0);
                        },
                      ),
                    ),
                    _buildInputBar(),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildChatHeader() {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: VoicyColors.gold.withOpacity(0.2))),
        color: VoicyColors.surfaceDark.withOpacity(0.8),
      ),
      child: Row(
        children: [
          IconButton(
            onPressed: onBack,
            icon: const Icon(Icons.arrow_back_ios_new_rounded, color: VoicyColors.gold, size: 18),
          ),
          const SizedBox(width: 8),
          Container(
            width: 36, height: 36,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: VoicyColors.primary,
              boxShadow: [BoxShadow(color: VoicyColors.primary.withOpacity(0.5), blurRadius: 12)],
            ),
            child: const Icon(Icons.headset_mic_rounded, color: Colors.white, size: 18),
          ),
          const SizedBox(width: 12),
          ShaderMask(
            shaderCallback: (bounds) => VoicyColors.goldGradient.createShader(bounds),
            child: const Text(
              'Voicy Support / সহায়তা',
              style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 18, letterSpacing: 0.5),
            ),
          ),
          const Spacer(),
          // Online indicator
          Row(
            children: [
              Container(
                width: 8, height: 8,
                decoration: const BoxDecoration(
                  shape: BoxShape.circle,
                  color: Color(0xFF22C55E),
                  boxShadow: [BoxShadow(color: Color(0xFF22C55E), blurRadius: 6)],
                ),
              ),
              const SizedBox(width: 6),
              const Text('Online', style: TextStyle(color: Color(0xFF22C55E), fontSize: 12)),
            ],
          ),
          const SizedBox(width: 16),
          const Icon(Icons.more_vert_rounded, color: VoicyColors.gold, size: 22),
        ],
      ),
    );
  }

  Widget _messageBubble({required String text, required String time, required bool isUser}) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16),
      child: Row(
        mainAxisAlignment: isUser ? MainAxisAlignment.end : MainAxisAlignment.start,
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          if (!isUser) ...[
            Container(
              width: 32, height: 32,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: VoicyColors.primary,
                boxShadow: [BoxShadow(color: VoicyColors.primary.withOpacity(0.3), blurRadius: 8)],
              ),
              child: const Icon(Icons.headset_mic_rounded, color: Colors.white, size: 16),
            ),
            const SizedBox(width: 8),
          ],
          Flexible(
            child: Column(
              crossAxisAlignment: isUser ? CrossAxisAlignment.end : CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
                  constraints: const BoxConstraints(maxWidth: 480),
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.only(
                      topLeft: const Radius.circular(18),
                      topRight: const Radius.circular(18),
                      bottomLeft: Radius.circular(isUser ? 18 : 4),
                      bottomRight: Radius.circular(isUser ? 4 : 18),
                    ),
                    color: isUser
                        ? VoicyColors.primary.withOpacity(0.85)
                        : VoicyColors.cosmicBlack,
                    border: Border.all(
                      color: isUser ? Colors.transparent : VoicyColors.gold.withOpacity(0.15),
                    ),
                    boxShadow: isUser
                        ? [BoxShadow(color: VoicyColors.primary.withOpacity(0.25), blurRadius: 12)]
                        : null,
                  ),
                  child: Text(text, style: const TextStyle(color: Colors.white, fontSize: 14, height: 1.5)),
                ),
                const SizedBox(height: 4),
                Text(time, style: const TextStyle(color: VoicyColors.slate500, fontSize: 10)),
              ],
            ),
          ),
          if (isUser) ...[
            const SizedBox(width: 8),
            const CircleAvatar(radius: 14, backgroundColor: VoicyColors.surfaceDark, child: Icon(Icons.person, color: VoicyColors.slate400, size: 14)),
          ],
        ],
      ),
    );
  }

  Widget _buildInputBar() {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        border: Border(top: BorderSide(color: VoicyColors.gold.withOpacity(0.15))),
        color: VoicyColors.cosmicBlack,
      ),
      child: Row(
        children: [
          Expanded(
            child: Container(
              height: 44,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(22),
                border: Border.all(color: VoicyColors.glassBorder),
                color: VoicyColors.surfaceDark,
              ),
              child: const Row(
                children: [
                  Icon(Icons.attach_file_rounded, color: VoicyColors.slate400, size: 18),
                  SizedBox(width: 8),
                  Expanded(child: Text('Type a message...', style: TextStyle(color: VoicyColors.slate500, fontSize: 13))),
                  Icon(Icons.emoji_emotions_outlined, color: VoicyColors.slate400, size: 18),
                ],
              ),
            ),
          ),
          const SizedBox(width: 10),
          Container(
            width: 44, height: 44,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              color: VoicyColors.primary,
              boxShadow: [BoxShadow(color: VoicyColors.primary.withOpacity(0.45), blurRadius: 12)],
            ),
            child: const Icon(Icons.send_rounded, color: Colors.white, size: 20),
          ),
        ],
      ),
    );
  }
}
