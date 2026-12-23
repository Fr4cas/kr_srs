import 'package:flutter_test/flutter_test.dart';
import 'package:kr_srs/main.dart';
import 'package:kr_srs/ui/home/widgets/profile_header.dart';

void main() {
  testWidgets('Home screen displays profile header', (
    WidgetTester tester,
  ) async {
    await tester.pumpWidget(const MyApp());

    expect(find.byType(ProfileHeader), findsOneWidget);
  });
}