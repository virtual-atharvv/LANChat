import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:lanchat/presentation/providers/app_providers.dart';
import 'package:lanchat/presentation/screens/chat_view_screen.dart';
import 'package:lanchat/presentation/screens/home_shell.dart';
import 'package:lanchat/presentation/screens/onboarding_screen.dart';
import 'package:lanchat/presentation/screens/peer_profile_screen.dart';
import 'package:lanchat/presentation/screens/room_creator_screen.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  final bootState = ref.watch(bootstrapProvider);

  return GoRouter(
    initialLocation: '/home',
    redirect: (context, state) {
      final isInitialized = bootState.valueOrNull != null;
      final onOnboarding = state.matchedLocation == '/onboarding';
      if (!isInitialized && !onOnboarding) return '/onboarding';
      if (isInitialized && onOnboarding) return '/home';
      return null;
    },
    routes: [
      GoRoute(
        path: '/onboarding',
        builder: (context, state) => const OnboardingScreen(),
      ),
      GoRoute(
        path: '/home',
        builder: (context, state) => const HomeShell(),
      ),
      GoRoute(
        path: '/chat/:roomId',
        builder: (context, state) => ChatViewScreen(
          roomId: state.pathParameters['roomId']!,
          roomName: state.uri.queryParameters['name'] ?? 'Chat',
        ),
      ),
      GoRoute(
        path: '/create-room',
        builder: (context, state) => const RoomCreatorScreen(),
      ),
      GoRoute(
        path: '/peer/:peerId',
        builder: (context, state) => PeerProfileScreen(
          peerId: state.pathParameters['peerId']!,
        ),
      ),
    ],
  );
});
