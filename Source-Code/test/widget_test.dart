import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

import 'package:waveguard/app.dart';

void main() {
  testWidgets('Waveguard splash transitions to responsive navigation shell', (
    tester,
  ) async {
    await tester.pumpWidget(const WaveguardApp());

    // Splash screen renders first
    expect(find.text('Waveguard'), findsOneWidget);
    expect(find.text('Tsunami Safety Awareness'), findsOneWidget);

    // Tap splash to skip directly to main shell
    await tester.tap(find.text('Waveguard'));
    await tester.pumpAndSettle();

    // Bottom navigation tabs render
    expect(find.text('Home'), findsOneWidget);
    expect(find.text('Alerts'), findsOneWidget);
    expect(find.text('Map'), findsOneWidget);
    expect(find.text('Checklist'), findsWidgets);
    expect(find.text('Guide'), findsOneWidget);

    // Navigate to Alerts tab
    await tester.tap(find.text('Alerts'));
    await tester.pumpAndSettle();
    expect(find.text('Warnings & Alerts'), findsOneWidget);
    expect(find.text('Official Alert Levels'), findsOneWidget);

    // Navigate to Map tab and switch selected location
    await tester.tap(find.text('Map'));
    await tester.pumpAndSettle();
    expect(find.text('Evacuation Map'), findsOneWidget);
    final highlandFinder = find.text('Highland Community Hall');
    await tester.scrollUntilVisible(
      highlandFinder,
      200,
      scrollable: find.byType(Scrollable).last,
    );
    await tester.tap(highlandFinder);
    await tester.pumpAndSettle();
    expect(find.text('Highland Community Hall'), findsWidgets);

    // Navigate to Checklist tab and toggle an item
    await tester.tap(find.text('Checklist').last);
    await tester.pumpAndSettle();
    expect(find.text('Preparedness Checklist'), findsOneWidget);
    final listScrollable = find.byType(Scrollable).first;
    final waterItem = find.text('Drinking water (3-day supply)');
    await tester.scrollUntilVisible(
      waterItem,
      250,
      scrollable: listScrollable,
    );
    await tester.tap(waterItem);
    await tester.pumpAndSettle();
    await tester.scrollUntilVisible(
      find.text('1 of 12 essentials ready'),
      -250,
      scrollable: listScrollable,
    );
    expect(find.text('1 of 12 essentials ready'), findsOneWidget);

    // Navigate to Guide tab, toggle Voice Assistant, open Quiz and back
    await tester.tap(find.text('Guide'));
    await tester.pumpAndSettle();
    expect(find.text('Safety Guide'), findsWidgets);
    await tester.tap(find.text('Listen'));
    await tester.pump();
    expect(find.text('Stop'), findsOneWidget);
    await tester.tap(find.text('Stop'));
    await tester.pumpAndSettle();

    await tester.tap(find.text('Tsunami Awareness Quiz'));
    await tester.pumpAndSettle();
    expect(find.text('Question 1 of 6'), findsOneWidget);
    await tester.tap(find.text('Move immediately to high ground or inland'));
    await tester.pumpAndSettle();
    expect(find.text('Correct!'), findsOneWidget);
    await tester.pageBack();
    await tester.pumpAndSettle();

    // Open SOS page from Home tab
    await tester.tap(find.text('Home'));
    await tester.pumpAndSettle();
    await tester.tap(find.text('SOS'));
    await tester.pumpAndSettle();
    expect(find.text('SOS Assistance'), findsOneWidget);
    await tester.tap(find.text('TAP SOS'));
    await tester.pumpAndSettle();
    expect(find.text('SOS MODE ACTIVE'), findsOneWidget);
  });
}
