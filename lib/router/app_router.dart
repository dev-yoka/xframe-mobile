import 'package:flutter/foundation.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:xframe_mobile/auth/auth_controller.dart';
import 'package:xframe_mobile/auth/auth_state.dart';
import 'package:xframe_mobile/config/env.dart';
import 'package:xframe_mobile/config/prototype_config.dart';
import 'package:xframe_mobile/features/approvals/approval_detail_screen.dart';
import 'package:xframe_mobile/features/approvals/approvals_list_screen.dart';
import 'package:xframe_mobile/features/auth/login_screen.dart';
import 'package:xframe_mobile/features/conversations/conversation_detail_screen.dart';
import 'package:xframe_mobile/features/conversations/conversations_list_screen.dart';
import 'package:xframe_mobile/features/dev/prototype_hub_screen.dart';
import 'package:xframe_mobile/features/notifications/notifications_screen.dart';
import 'package:xframe_mobile/features/onboarding/onboarding_screen.dart';
import 'package:xframe_mobile/features/profile/settings_screen.dart';
import 'package:xframe_mobile/features/quotes/quote_detail_screen.dart';
import 'package:xframe_mobile/features/shell/main_shell_screen.dart';
import 'package:xframe_mobile/features/splash/splash_screen.dart';

part 'app_router.g.dart';

@Riverpod(keepAlive: true)
GoRouter appRouter(AppRouterRef ref) {
  final authState = ref.watch(authControllerProvider);

  final bypassLogin =
      kDebugMode && (Env.bypassAuth || PrototypeConfig.isEnabled);

  return GoRouter(
    initialLocation: '/splash',
    redirect: (context, state) {
      final loc = state.matchedLocation;

      // Splash and onboarding always render — the splash decides where to go.
      if (loc == '/splash' || loc == '/onboarding') return null;

      final onLogin = loc == '/login';

      if (authState is AuthAuthenticating) return null;
      if (authState is AuthUnauthenticated) {
        return onLogin ? null : '/login';
      }
      if (authState is AuthAuthenticated || authState is AuthRefreshing) {
        return onLogin ? '/' : null;
      }
      return null;
    },
    routes: [
      GoRoute(
        path: '/splash',
        builder: (context, state) => const SplashScreen(),
      ),
      GoRoute(
        path: '/onboarding',
        builder: (context, state) => OnboardingScreen(
          onDone: () => context.go(bypassLogin ? '/' : '/login'),
        ),
      ),
      GoRoute(
        path: '/login',
        builder: (context, state) => const LoginScreen(),
      ),
      GoRoute(
        path: '/',
        builder: (context, state) => PrototypeConfig.isEnabled
            ? const MainShellScreen()
            : const ConversationsListScreen(),
        routes: [
          GoRoute(
            path: 'conversations/:id',
            builder: (context, state) => ConversationDetailScreen(
              conversationId: state.pathParameters['id']!,
            ),
          ),
          GoRoute(
            path: 'quotes/:id',
            builder: (context, state) => QuoteDetailScreen(
              quoteId: state.pathParameters['id']!,
            ),
          ),
          GoRoute(
            path: 'approvals',
            builder: (context, state) => const ApprovalsListScreen(),
            routes: [
              GoRoute(
                path: ':id',
                builder: (context, state) => ApprovalDetailScreen(
                  approvalId: state.pathParameters['id']!,
                ),
              ),
            ],
          ),
          GoRoute(
            path: 'notifications',
            builder: (context, state) => const NotificationsScreen(),
          ),
          GoRoute(
            path: 'settings',
            builder: (context, state) => const SettingsScreen(),
          ),
          GoRoute(
            path: 'developer',
            builder: (context, state) => const PrototypeHubScreen(),
          ),
        ],
      ),
    ],
  );
}
