import 'package:flutter_test/flutter_test.dart';
import 'package:kanola_skincare/main.dart';

void main() {

  testWidgets(
    'Kanola app loads successfully',
        (WidgetTester tester) async {

      // Load app
      await tester.pumpWidget(
        const KanolaApp(),
      );

      // Check app loaded
      expect(
        find.byType(KanolaApp),
        findsOneWidget,
      );
    },
  );
}