import 'package:flutter/cupertino.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:xframe_mobile/ui/components/xf_button.dart';

void main() {
  group('XfButton', () {
    testWidgets('renders the label', (tester) async {
      await tester.pumpWidget(
        CupertinoApp(
          home: CupertinoPageScaffold(
            child: Center(
              child: XfButton(label: 'Continue', onPressed: () {}),
            ),
          ),
        ),
      );
      expect(find.text('Continue'), findsOneWidget);
    });

    testWidgets('invokes onPressed when tapped', (tester) async {
      var taps = 0;
      await tester.pumpWidget(
        CupertinoApp(
          home: CupertinoPageScaffold(
            child: Center(
              child: XfButton(label: 'Tap', onPressed: () => taps++),
            ),
          ),
        ),
      );
      await tester.tap(find.text('Tap'));
      await tester.pump();
      expect(taps, 1);
    });

    testWidgets('does not invoke onPressed when disabled', (tester) async {
      var taps = 0;
      await tester.pumpWidget(
        CupertinoApp(
          home: CupertinoPageScaffold(
            child: Center(
              child: XfButton(
                label: 'Disabled',
                onPressed: null,
              ),
            ),
          ),
        ),
      );
      await tester.tap(find.text('Disabled'));
      await tester.pump();
      expect(taps, 0);
    });

    testWidgets('shows activity indicator when loading', (tester) async {
      await tester.pumpWidget(
        CupertinoApp(
          home: CupertinoPageScaffold(
            child: Center(
              child: XfButton(
                label: 'Submitting',
                onPressed: () {},
                loading: true,
              ),
            ),
          ),
        ),
      );
      expect(find.byType(CupertinoActivityIndicator), findsOneWidget);
      expect(find.text('Submitting'), findsNothing);
    });
  });
}
