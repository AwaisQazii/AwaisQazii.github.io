import 'package:flutter_portfolio/main.dart';
import 'package:flutter_portfolio/view/main/components/dark_snow_background.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';

void main() {
  testWidgets('portfolio renders core sections and toggles theme mode',
      (WidgetTester tester) async {
    tester.view.physicalSize = const Size(1280, 900);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    await tester.pumpWidget(const MyApp());
    await tester.pump(const Duration(milliseconds: 200));

    // Core navigation & brand render
    expect(find.text('Owais Ahmed'), findsOneWidget);
    expect(find.text('Work'), findsOneWidget);
    expect(find.text('Experience'), findsOneWidget);
    expect(find.text('Notes'), findsOneWidget);
    expect(find.text('Contact'), findsOneWidget);
    expect(find.byType(DarkSnowBackground), findsOneWidget);

    // Toggle from dark mode to light mode
    expect(find.byIcon(Icons.light_mode_outlined), findsOneWidget);
    await tester.tap(find.byIcon(Icons.light_mode_outlined));
    await tester.pump(const Duration(milliseconds: 200));
    expect(find.byIcon(Icons.dark_mode_outlined), findsOneWidget);
  });
}
