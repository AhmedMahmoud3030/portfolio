import 'package:customer_app/src/app.dart';
import 'package:customer_app/src/di.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  setUpAll(configureDependencies);

  testWidgets('browses from home to a filtered list in both languages', (
    tester,
  ) async {
    tester.platformDispatcher.localeTestValue = const Locale('en');
    addTearDown(tester.platformDispatcher.clearLocaleTestValue);
    tester.view
      ..physicalSize = const Size(1080, 2400)
      ..devicePixelRatio = 3;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const WaslaApp());
    await tester.pumpAndSettle();
    expect(find.text('What do you need today?'), findsOneWidget);
    expect(find.text('Home deep cleaning'), findsOneWidget);

    await tester.tap(find.text('Plumbing'));
    await tester.pumpAndSettle();
    expect(find.text('Leak repair'), findsOneWidget);
    expect(find.text('Home deep cleaning'), findsNothing);

    await tester.pageBack();
    await tester.pumpAndSettle();
    await tester.tap(find.text('العربية'));
    await tester.pumpAndSettle();
    expect(find.text('ماذا تحتاج اليوم؟'), findsOneWidget);
    expect(
      Directionality.of(tester.element(find.text('ماذا تحتاج اليوم؟'))),
      TextDirection.rtl,
    );
  });
}
