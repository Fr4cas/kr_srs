import 'package:flutter_test/flutter_test.dart';
import 'package:kr_srs/main.dart';
import 'package:kr_srs/ui/home/widgets/profile_header.dart';
import 'package:kr_srs/ui/home/widgets/learn_card.dart';
import 'package:kr_srs/ui/home/widgets/review_card.dart';

void main() {
  testWidgets('Home screen displays correctly', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    expect(find.byType(ProfileHeader), findsOneWidget);
    expect(find.byType(LearnCard), findsOneWidget);
    expect(find.byType(ReviewCard), findsOneWidget);
  });
}