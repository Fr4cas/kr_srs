import 'package:flutter_test/flutter_test.dart';
import 'package:material_ui/material_ui.dart';
import 'package:kr_srs/ui/home/widgets/home_screen.dart';
import 'package:kr_srs/ui/home/widgets/profile_header.dart';
import 'package:kr_srs/ui/home/widgets/learn_card.dart';
import 'package:kr_srs/ui/home/widgets/review_card.dart';
import 'package:kr_srs/ui/home/widgets/progress_card.dart';
import 'package:kr_srs/ui/home/widgets/streak_card.dart';
import 'package:kr_srs/ui/home/widgets/forecast_card.dart';

void main() {
  testWidgets('Home screen displays correctly', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MaterialApp(
      home: HomeScreen(),
    ));

    Future<void> expectSectionVisible(Type widgetType) async {
      final finder = find.byType(widgetType);
      await tester.scrollUntilVisible(finder, 200.0);
      expect(finder, findsOneWidget);
    }

    await expectSectionVisible(ProfileHeader);
    await expectSectionVisible(LearnCard);
    await expectSectionVisible(ReviewCard);
    await expectSectionVisible(StreakCard);
    await expectSectionVisible(ForecastCard);
    await expectSectionVisible(ProgressCard);
  });
}