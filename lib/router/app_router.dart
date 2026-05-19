import 'package:flutter/foundation.dart';
import 'package:go_router/go_router.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:xframe_mobile/auth/auth_controller.dart';
import 'package:xframe_mobile/config/env.dart';
import 'package:xframe_mobile/config/prototype_config.dart';
import 'package:xframe_mobile/auth/auth_state.dart';
import 'package:xframe_mobile/features/auth/login_screen.dart';
import 'package:xframe_mobile/features/conversations/conversation_detail_screen.dart';
import 'package:xframe_mobile/features/conversations/conversations_list_screen.dart';
import 'package:xframe_mobile/features/shell/main_shell_screen.dart';

part 'app_router.g.dart';

@Riverpod(keepAlive: true)
GoRouter appRouter(AppRouterRef ref) {
  final authState = ref.watch(authControllerProvider);

  final bypassLogin =
      kDebugMode && (Env.bypassAuth || PrototypeConfig.isEnabled);

  return GoRouter(
    initialLocation: bypassLogin ? '/' : '/login',
    redirect: (context, state) {
      final onLogin = state.matchedLocation == '/login';

      if (authState is AuthAuthenticating) {
        return null;
      }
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
        ],
      ),
    ],
  );
}
