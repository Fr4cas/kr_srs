import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:kr_srs/ui/core/ui/main_screen.dart';
import 'package:kr_srs/ui/home/widgets/home_screen.dart';
import 'package:kr_srs/ui/content/widgets/content_screen.dart';

void main() {
  testWidgets('MainScreen displays Home by default', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: MainScreen(),
      ),
    );

    expect(find.byType(HomeScreen), findsOneWidget);
    expect(find.text('Home'), findsOneWidget);
  });

  testWidgets('MainScreen switches between Home and Content', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: MainScreen(),
      ),
    );

    await tester.tap(find.text('Content'));
    await tester.pumpAndSettle();

    expect(find.byType(ContentScreen), findsOneWidget);
    expect(find.text('Content Library'), findsOneWidget);

    await tester.tap(find.text('Home'));
    await tester.pumpAndSettle();

    expect(find.byType(HomeScreen), findsOneWidget);
  });
}