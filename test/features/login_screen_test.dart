import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:xframe_mobile/auth/auth_controller.dart';
import 'package:xframe_mobile/auth/auth_failure.dart';
import 'package:xframe_mobile/auth/auth_state.dart';
import 'package:xframe_mobile/features/auth/login_screen.dart';
import 'package:xframe_mobile/ui/components/xf_button.dart';
import 'package:xframe_mobile/ui/theme.dart';

class _TestAuthController extends AuthController {
  AuthFailure? failureToThrow;

  @override
  AuthState build() => const AuthState.unauthenticated();

  @override
  Future<void> signIn({required String email, required String password}) async {
    if (failureToThrow != null) {
      throw failureToThrow!;
    }
    state = const AuthState.authenticated();
  }
}

void main() {
  testWidgets('shows validation errors when fields are empty', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          authControllerProvider.overrideWith(_TestAuthController.new),
        ],
        child: CupertinoApp(
          theme: xfLightTheme,
          home: const LoginScreen(),
        ),
      ),
    );

    await tester.tap(find.byType(XfButton));
    await tester.pump();

    expect(find.text('Email is required'), findsOneWidget);
    expect(find.text('Password is required'), findsOneWidget);
  });

  testWidgets('shows banner on invalid credentials', (tester) async {
    final controller = _TestAuthController()
      ..failureToThrow = const AuthFailure.invalidCredentials();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          authControllerProvider.overrideWith(() => controller),
        ],
        child: CupertinoApp(
          theme: xfLightTheme,
          home: const LoginScreen(),
        ),
      ),
    );

    await tester.enterText(
      find.byType(CupertinoTextField).at(0),
      'user@example.com',
    );
    await tester.enterText(find.byType(CupertinoTextField).at(1), 'wrong');
    await tester.tap(find.byType(XfButton));
    await tester.pump();
    await tester.pump();

    expect(find.text('Email or password is incorrect.'), findsOneWidget);
  });

  testWidgets('submits credentials on happy path', (tester) async {
    final container = ProviderContainer(
      overrides: [
        authControllerProvider.overrideWith(_TestAuthController.new),
      ],
    );
    addTearDown(container.dispose);

    await tester.pumpWidget(
      UncontrolledProviderScope(
        container: container,
        child: CupertinoApp(
          theme: xfLightTheme,
          home: const LoginScreen(),
        ),
      ),
    );

    await tester.enterText(
      find.byType(CupertinoTextField).at(0),
      'user@example.com',
    );
    await tester.enterText(find.byType(CupertinoTextField).at(1), 'secret');
    await tester.tap(find.byType(XfButton));
    await tester.pump();
    await tester.pump();

    expect(
      container.read(authControllerProvider),
      isA<AuthAuthenticated>(),
    );
  });
}
