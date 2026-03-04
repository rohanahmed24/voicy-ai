import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:google_fonts/google_fonts.dart';
import 'theme/voicy_theme.dart';
import 'screens/welcome_screen.dart';
import 'screens/dashboard_screen.dart';
import 'screens/live_transcription_screen.dart';
import 'screens/live_translation_screen.dart';
import 'screens/library_screen.dart';
import 'screens/pricing_screen.dart';
import 'screens/speaker_profile_screen.dart';
import 'screens/refer_friend_screen.dart';
import 'screens/ai_insights_screen.dart';
import 'screens/export_modal_screen.dart';
import 'screens/tutorial_screen.dart';
// New screens
import 'screens/history_calendar_screen.dart';
import 'screens/notification_screen.dart';
import 'screens/user_profile_screen.dart';
import 'screens/support_chat_screen.dart';
import 'screens/voice_command_overlay_screen.dart';
import 'screens/terms_screen.dart';

final _router = GoRouter(
  initialLocation: '/welcome',
  routes: [
    GoRoute(
      path: '/welcome',
      builder: (context, state) => WelcomeScreen(
        onGetStarted: () => context.go('/terms'),
      ),
    ),
    GoRoute(
      path: '/terms',
      builder: (context, state) => TermsOfServiceScreen(
        onAccept: () => context.go('/tutorial'),
      ),
    ),
    GoRoute(
      path: '/tutorial',
      builder: (context, state) => TutorialScreen(
        onDone: () => context.go('/dashboard'),
      ),
    ),
    GoRoute(
      path: '/dashboard',
      builder: (context, state) => DashboardScreen(
        onRecord: () => context.go('/live-transcription'),
        onNavigate: (route) => context.go(route),
      ),
    ),
    GoRoute(
      path: '/live-transcription',
      builder: (context, state) => LiveTranscriptionScreen(
        onComplete: () => context.go('/ai-insights'),
        onBack: () => context.go('/dashboard'),
      ),
    ),
    GoRoute(
      path: '/live-translation',
      builder: (context, state) => LiveTranslationScreen(
        onBack: () => context.go('/dashboard'),
      ),
    ),
    GoRoute(
      path: '/library',
      builder: (context, state) => LibraryScreen(
        onBack: () => context.go('/dashboard'),
        onSelectRecording: (id) => context.go('/ai-insights'),
      ),
    ),
    GoRoute(
      path: '/pricing',
      builder: (context, state) => PricingScreen(
        onBack: () => context.go('/dashboard'),
      ),
    ),
    GoRoute(
      path: '/speaker-profile',
      builder: (context, state) => SpeakerProfileScreen(
        onBack: () => context.go('/dashboard'),
      ),
    ),
    GoRoute(
      path: '/refer-friend',
      builder: (context, state) => ReferFriendScreen(
        onBack: () => context.go('/dashboard'),
      ),
    ),
    GoRoute(
      path: '/ai-insights',
      builder: (context, state) => AIInsightsScreen(
        onBack: () => context.go('/dashboard'),
        onExport: () => context.go('/export'),
      ),
    ),
    GoRoute(
      path: '/export',
      builder: (context, state) => ExportModalScreen(
        onClose: () => context.go('/ai-insights'),
      ),
    ),
    GoRoute(
      path: '/history',
      builder: (context, state) => HistoryCalendarScreen(
        onBack: () => context.go('/dashboard'),
        onNavigate: (route) => context.go(route),
      ),
    ),
    GoRoute(
      path: '/notifications',
      builder: (context, state) => NotificationScreen(
        onBack: () => context.go('/dashboard'),
      ),
    ),
    GoRoute(
      path: '/profile',
      builder: (context, state) => UserProfileScreen(
        onBack: () => context.go('/dashboard'),
        onNavigate: (route) => context.go(route),
      ),
    ),
    GoRoute(
      path: '/support',
      builder: (context, state) => SupportChatScreen(
        onBack: () => context.go('/dashboard'),
      ),
    ),
    GoRoute(
      path: '/voice-command',
      builder: (context, state) => VoiceCommandOverlayScreen(
        onDismiss: () => context.go('/dashboard'),
      ),
    ),
  ],
);

void main() {
  runApp(const VoicyApp());
}

class VoicyApp extends StatelessWidget {
  const VoicyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      title: 'Voicy AI',
      debugShowCheckedModeBanner: false,
      theme: VoicyTheme.dark.copyWith(
        textTheme: GoogleFonts.manropeTextTheme(VoicyTheme.dark.textTheme).apply(
          bodyColor: Colors.white,
          displayColor: Colors.white,
        ),
      ),
      routerConfig: _router,
    );
  }
}
