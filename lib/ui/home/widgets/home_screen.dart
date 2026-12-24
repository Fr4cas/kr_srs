import 'package:material_ui/material_ui.dart';
import 'package:kr_srs/ui/home/widgets/profile_header.dart';
import 'package:kr_srs/ui/home/widgets/learn_card.dart';
import 'package:kr_srs/ui/home/widgets/review_card.dart';
import 'package:kr_srs/ui/home/widgets/streak_card.dart';
import 'package:kr_srs/ui/home/widgets/forecast_card.dart';
import 'package:kr_srs/ui/home/widgets/progress_card.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const ProfileHeader(),
                const SizedBox(height: 24),
                const LearnCard(),
                const SizedBox(height: 24),
                const ReviewCard(),
                const SizedBox(height: 12),
                const StreakCard(),
                const SizedBox(height: 12),
                const ForecastCard(),
                const SizedBox(height: 12),
                const ProgressCard(),
              ],
            ),
          ),
        )
      ),
    );
  }
}