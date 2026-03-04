import 'dart:async';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:speech_to_text/speech_to_text.dart' as stt;
import 'package:permission_handler/permission_handler.dart';
import '../theme/voicy_theme.dart';
import '../widgets/shared_widgets.dart';

class LiveTranscriptionScreen extends StatefulWidget {
  final VoidCallback? onComplete;
  final VoidCallback? onBack;

  const LiveTranscriptionScreen({super.key, this.onComplete, this.onBack});

  @override
  State<LiveTranscriptionScreen> createState() => _LiveTranscriptionScreenState();
}

class _LiveTranscriptionScreenState extends State<LiveTranscriptionScreen> {
  final List<Map<String, dynamic>> _messages = [];
  bool _isRecording = false;
  bool _speechEnabled = false;
  final stt.SpeechToText _speech = stt.SpeechToText();
  String _lastWords = '';
  final ScrollController _scrollController = ScrollController();

  final List<Map<String, dynamic>> _mockSequence = [
    {
      'name': 'Rahim (Bengali)',
      'text': 'হ্যালো, আজকের মিটিংয়ে যোগ দেওয়ার জন্য ধন্যবাদ। আমরা কি নতুন প্রজেক্টের টাইমলাইন নিয়ে আলোচনা শুরু করতে পারি?',
      'isRight': false,
      'color': VoicyColors.primary,
    },
    {
      'name': 'Sarah (English)',
      'text': 'Hello, thank you for joining today\'s meeting. Can we start discussing the new project timeline?',
      'isRight': true,
      'color': VoicyColors.neonCyan,
    },
    {
      'name': 'Rahim (Bengali)',
      'text': 'হ্যাঁ, অবশ্যই। প্রাথমিক ডিজাইনগুলো আগামী সপ্তাহের মধ্যে প্রস্তুত হয়ে যাবে।',
      'isRight': false,
      'color': VoicyColors.primary,
    },
    {
      'name': 'Sarah (English)',
      'text': 'That sounds great! Our team is ready to review those designs.',
      'isRight': true,
      'color': VoicyColors.neonCyan,
    },
  ];

  @override
  void initState() {
    super.initState();
    _initSpeech();
  }

  void _initSpeech() async {
    // Request permissions
    var status = await Permission.microphone.request();
    if (status.isGranted) {
      _speechEnabled = await _speech.initialize(
        onStatus: (val) => print('onStatus: $val'),
        onError: (val) => print('onError: $val'),
      );
      if (_speechEnabled) {
        _startListening();
      }
    } else {
      // Permission denied - handle gracefully or show message
      setState(() {
        _messages.add({
          'name': 'System',
          'text': 'Microphone permission is required for live transcription.',
          'isRight': false,
          'color': VoicyColors.slate500,
        });
      });
    }
  }

  void _startListening() async {
    await _speech.listen(
      onResult: (val) => setState(() {
        _lastWords = val.recognizedWords;
        _isRecording = true;
        // In a real app, we'd process sentence completion here.
        // For now, we update the "live" view.
      }),
      localeId: 'bn_BD', // Default to Bengali, or dynamic based on app settings
    );
    setState(() {
      _isRecording = true;
    });
  }

  void _stopListening() async {
    await _speech.stop();
    setState(() {
      _isRecording = false;
      if (_lastWords.isNotEmpty) {
        _messages.add({
          'name': 'You',
          'text': _lastWords,
          'isRight': true,
          'color': VoicyColors.primary,
        });
        _lastWords = '';
      }
    });
  }

  void _scrollToBottom() {
    Future.delayed(const Duration(milliseconds: 100), () {
      if (_scrollController.hasClients) {
        _scrollController.animateTo(
          _scrollController.position.maxScrollExtent,
          duration: const Duration(milliseconds: 300),
          curve: Curves.easeOut,
        );
      }
    });
  }

  @override
  void dispose() {
    _speech.cancel();
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: VoicyColors.cosmicBlack,
      body: CosmicBackground(
        child: SafeArea(
          child: Column(
            children: [
              _buildHeader(),
              _buildSessionBanner(),
              Expanded(
                child: ListView.builder(
                  controller: _scrollController,
                  padding: const EdgeInsets.fromLTRB(16, 16, 16, 80),
                  itemCount: _messages.length + (_isRecording ? 1 : (_lastWords.isNotEmpty ? 1 : 0)),
                  itemBuilder: (context, index) {
                    if (index < _messages.length) {
                      final m = _messages[index];
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 16),
                        child: _speakerBubble(
                          name: m['name'],
                          text: m['text'],
                          isRight: m['isRight'],
                          color: m['color'],
                        ).animate().fadeIn(duration: 400.ms).slideX(begin: m['isRight'] ? 0.05 : -0.05, end: 0),
                      );
                    } else if (_isRecording || _lastWords.isNotEmpty) {
                      return Padding(
                        padding: const EdgeInsets.only(bottom: 16),
                        child: _speakerBubble(
                          name: 'You (Live)',
                          text: _lastWords.isEmpty ? '...' : _lastWords,
                          isRight: true,
                          color: VoicyColors.primary,
                        ),
                      );
                    } else {
                      return const SizedBox();
                    }
                  },
                ),
              ),
              _buildControlBar(),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Container(
      height: 56,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: VoicyColors.glassBorder)),
      ),
      child: Row(
        children: [
          IconButton(
            onPressed: widget.onBack,
            icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white, size: 20),
          ),
          const SizedBox(width: 8),
          const VoicyLogo(size: 22, color: VoicyColors.primary),
          const SizedBox(width: 8),
          const Text('Voicy', style: TextStyle(color: Colors.white, fontWeight: FontWeight.bold, fontSize: 16, letterSpacing: 1)),
          const Spacer(),
          const Text('Live Transcription', style: TextStyle(color: VoicyColors.slate400, fontSize: 13)),
          const SizedBox(width: 12),
          const CircleAvatar(radius: 16, backgroundColor: Color(0xFF14141E), child: Icon(Icons.person, color: VoicyColors.slate300, size: 16)),
        ],
      ),
    );
  }

  Widget _buildSessionBanner() {
    return Container(
      margin: const EdgeInsets.all(16),
      height: 180,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        gradient: LinearGradient(
          colors: [
            VoicyColors.neonCyan.withOpacity(0.15),
            VoicyColors.primary.withOpacity(0.15),
            Colors.black.withOpacity(0.4),
          ],
        ),
        border: Border.all(color: VoicyColors.primary.withOpacity(0.2)),
      ),
      child: Stack(
        children: [
          Padding(
            padding: const EdgeInsets.all(16),
            child: Align(
              alignment: Alignment.bottomCenter,
              child: WaveformWidget(
                primaryColor: VoicyColors.primary,
                secondaryColor: VoicyColors.neonCyan,
                height: 64,
                barCount: 26,
              ).animate(onPlay: (c) => c.repeat()).shimmer(color: Colors.white.withOpacity(0.1)),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.start,
              children: [
                const Text('Live Transcription', style: TextStyle(
                  color: Colors.white, fontSize: 28, fontWeight: FontWeight.w900,
                )),
                const SizedBox(height: 6),
                Row(
                  children: [
                    Container(
                      width: 8, height: 8,
                      decoration: BoxDecoration(
                        color: _isRecording ? Colors.red : VoicyColors.slate500,
                        shape: BoxShape.circle,
                        boxShadow: _isRecording ? [const BoxShadow(color: Colors.red, blurRadius: 6)] : null,
                      ),
                    ).animate(onPlay: (c) => _isRecording ? c.repeat(reverse: true) : c.stop()).fade(duration: 800.ms),
                    const SizedBox(width: 8),
                    Text(_isRecording ? 'Recording Session - Client Meeting' : 'Session Paused', style: const TextStyle(color: VoicyColors.slate400, fontSize: 13)),
                  ],
                ),
              ],
            ),
          ),
          Positioned(
            right: 16,
            top: 16,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(20),
                border: Border.all(color: VoicyColors.primary.withOpacity(0.3)),
                color: VoicyColors.surfaceDark.withOpacity(0.8),
              ),
              child: const Row(
                children: [
                  Icon(Icons.language, color: VoicyColors.primary, size: 14),
                  SizedBox(width: 4),
                  Text('বাংলা / EN', style: TextStyle(color: Colors.white, fontSize: 12, fontWeight: FontWeight.w500)),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _speakerBubble({
    required String name,
    required String text,
    required bool isRight,
    required Color color,
  }) {
    final bubble = Column(
      crossAxisAlignment: isRight ? CrossAxisAlignment.end : CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsets.only(left: isRight ? 0 : 4, right: isRight ? 4 : 0, bottom: 4),
          child: Text(name, style: const TextStyle(color: VoicyColors.slate500, fontSize: 11, fontWeight: FontWeight.w500)),
        ),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.only(
              topLeft: const Radius.circular(18),
              topRight: const Radius.circular(18),
              bottomLeft: Radius.circular(isRight ? 18 : 4),
              bottomRight: Radius.circular(isRight ? 4 : 18),
            ),
            color: VoicyColors.surfaceDark,
            border: Border.all(color: color.withOpacity(0.2)),
          ),
          child: Text(text, style: const TextStyle(color: VoicyColors.slate100, fontSize: 14, height: 1.5)),
        ),
      ],
    );

    final avatar = CircleAvatar(
      radius: 18,
      backgroundColor: color.withOpacity(0.2),
      child: Icon(Icons.person, color: color, size: 18),
    );

    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      mainAxisAlignment: isRight ? MainAxisAlignment.end : MainAxisAlignment.start,
      children: isRight
          ? [
              Flexible(child: bubble),
              const SizedBox(width: 8),
              avatar,
            ]
          : [
              avatar,
              const SizedBox(width: 8),
              Flexible(child: bubble),
            ],
    );
  }

  Widget _typingIndicator() {
    return Row(
      children: [
        CircleAvatar(
          radius: 18,
          backgroundColor: VoicyColors.primary.withOpacity(0.2),
          child: const Icon(Icons.person, color: VoicyColors.primary, size: 16, ),
        ),
        const SizedBox(width: 8),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 14),
          decoration: BoxDecoration(
            borderRadius: const BorderRadius.only(
              topLeft: Radius.circular(18), topRight: Radius.circular(18), bottomRight: Radius.circular(18),
            ),
            color: VoicyColors.surfaceDark.withOpacity(0.5),
            border: Border.all(color: VoicyColors.glassBorder),
          ),
          child: Row(
            children: List.generate(3, (i) => Container(
              width: 8, height: 8,
              margin: const EdgeInsets.symmetric(horizontal: 2),
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                color: VoicyColors.slate400,
              ),
            ).animate(delay: (i * 200).ms, onPlay: (c) => c.repeat(reverse: true))
              .scale(begin: const Offset(0.6, 0.6), end: const Offset(1.0, 1.0))),
          ),
        ),
      ],
    );
  }

  Widget _buildControlBar() {
    return Container(
      height: 72,
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
          colors: [Colors.transparent, VoicyColors.cosmicBlack],
        ),
      ),
      child: Center(
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(36),
            color: VoicyColors.surfaceDark.withOpacity(0.9),
            border: Border.all(color: VoicyColors.glassBorder),
            boxShadow: [BoxShadow(color: Colors.black.withOpacity(0.4), blurRadius: 16)],
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              _controlBtn(Icons.settings_voice_rounded),
              const SizedBox(width: 16),
              GestureDetector(
                onTap: () {
                  if (_isRecording) {
                    _stopListening();
                    widget.onComplete?.call();
                  } else {
                    _startListening();
                  }
                },
                child: Container(
                  width: 52, height: 52,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: _isRecording ? Colors.red : VoicyColors.primary,
                    boxShadow: [BoxShadow(color: (_isRecording ? Colors.red : VoicyColors.primary).withOpacity(0.5), blurRadius: 16)],
                  ),
                  child: Icon(_isRecording ? Icons.stop_rounded : Icons.mic_rounded, color: Colors.white, size: 26),
                ),
              ),
              const SizedBox(width: 16),
              _controlBtn(Icons.translate_rounded),
              const SizedBox(width: 16),
              _controlBtn(Icons.more_vert_rounded),
            ],
          ),
        ),
      ),
    );
  }

  Widget _controlBtn(IconData icon) {
    return Container(
      width: 40, height: 40,
      decoration: BoxDecoration(
        shape: BoxShape.circle,
        color: VoicyColors.glassLight,
        border: Border.all(color: VoicyColors.glassBorder),
      ),
      child: Icon(icon, color: VoicyColors.slate300, size: 20),
    );
  }
}
