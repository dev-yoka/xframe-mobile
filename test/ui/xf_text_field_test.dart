import 'package:flutter/cupertino.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:xframe_mobile/ui/components/xf_text_field.dart';

void main() {
  group('XfTextField', () {
    testWidgets('renders label and placeholder', (tester) async {
      await tester.pumpWidget(
        const CupertinoApp(
          home: CupertinoPageScaffold(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: XfTextField(
                label: 'Email',
                placeholder: 'name@example.com',
              ),
            ),
          ),
        ),
      );
      expect(find.text('Email'), findsOneWidget);
      expect(find.text('name@example.com'), findsOneWidget);
    });

    testWidgets('shows error text when provided', (tester) async {
      await tester.pumpWidget(
        const CupertinoApp(
          home: CupertinoPageScaffold(
            child: Padding(
              padding: EdgeInsets.all(16),
              child: XfTextField(
                label: 'Email',
                errorText: 'Invalid format',
              ),
            ),
          ),
        ),
      );
      expect(find.text('Invalid format'), findsOneWidget);
    });

    testWidgets('fires onChanged', (tester) async {
      String? value;
      await tester.pumpWidget(
        CupertinoApp(
          home: CupertinoPageScaffold(
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: XfTextField(
                label: 'Email',
                onChanged: (v) => value = v,
              ),
            ),
          ),
        ),
      );
      await tester.enterText(find.byType(CupertinoTextField), 'a@b.com');
      expect(value, 'a@b.com');
    });
  });
}
