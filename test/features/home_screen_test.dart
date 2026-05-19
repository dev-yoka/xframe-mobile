import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:xframe_mobile/auth/auth_controller.dart';
import 'package:xframe_mobile/auth/auth_state.dart';
import 'package:xframe_mobile/features/home/home_screen.dart';
import 'package:xframe_mobile/ui/theme.dart';

void main() {
  testWidgets('HomeScreen renders the design-system showcase', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          authControllerProvider.overrideWith(
            () => _StubAuth(const AuthState.authenticated()),
          ),
        ],
        child: CupertinoApp(
          theme: xfLightTheme,
          home: const HomeScreen(),
        ),
      ),
    );
    expect(find.text('xFRAME'), findsOneWidget);
    expect(find.text('TYPE SCALE'), findsOneWidget);

    await tester.scrollUntilVisible(
      find.text('BUTTONS'),
      200,
      scrollable: find.byType(Scrollable).first,
    );
    expect(find.text('BUTTONS'), findsOneWidget);
  });

  testWidgets('HomeScreen renders in dark mode', (tester) async {
    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          authControllerProvider.overrideWith(
            () => _StubAuth(const AuthState.authenticated()),
          ),
        ],
        child: CupertinoApp(
          theme: xfDarkTheme,
          home: const HomeScreen(),
        ),
      ),
    );
    expect(find.text('xFRAME'), findsOneWidget);
  });
}

class _StubAuth extends AuthController {
  _StubAuth(this._state);

  final AuthState _state;

  @override
  AuthState build() => _state;
}
