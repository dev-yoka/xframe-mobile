import 'package:flutter/cupertino.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:xframe_mobile/auth/auth_controller.dart';
import 'package:xframe_mobile/auth/auth_state.dart';
import 'package:xframe_mobile/db/database_provider.dart';
import 'package:xframe_mobile/db/drift_database.dart';
import 'package:xframe_mobile/features/conversations/conversations_list_screen.dart';
import 'package:xframe_mobile/features/conversations/providers/conversation_providers.dart';
import 'package:xframe_mobile/ui/theme.dart';

void main() {
  testWidgets('ConversationsListScreen shows empty state', (tester) async {
    final db = XframeDatabase.memory();

    await tester.pumpWidget(
      ProviderScope(
        overrides: [
          authControllerProvider.overrideWith(
            () => _StubAuth(const AuthState.authenticated()),
          ),
          xframeDatabaseProvider.overrideWith((ref) => db),
          conversationsListProvider.overrideWith(
            () => _EmptyConversationsList(),
          ),
        ],
        child: CupertinoApp(
          theme: xfLightTheme,
          home: const ConversationsListScreen(),
        ),
      ),
    );

    await tester.pumpAndSettle();

    expect(find.text('Conversations'), findsOneWidget);
    expect(find.text('No conversations yet'), findsOneWidget);
  });
}

class _StubAuth extends AuthController {
  _StubAuth(this._state);

  final AuthState _state;

  @override
  AuthState build() => _state;
}

class _EmptyConversationsList extends ConversationsList {
  @override
  Future<List<CachedConversation>> build() async => [];
}
