import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:kr_srs/main.dart';
import 'package:kr_srs/ui/home/widgets/home_screen.dart';

void main() {
  testWidgets('KR SRS application launches correctly', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    expect(find.byType(MaterialApp), findsOneWidget);
    expect(find.byType(HomeScreen), findsOneWidget);
  });
}