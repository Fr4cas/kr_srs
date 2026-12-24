import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:kr_srs/ui/core/ui/main_screen.dart';
import 'package:kr_srs/ui/home/widgets/home_screen.dart';

void main() {
  testWidgets('MainScreen displays the Home screen', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: MainScreen(),
      ),
    );

    expect(find.byType(HomeScreen), findsOneWidget);
  });
}