import 'package:material_ui/material_ui.dart';
import 'package:kr_srs/ui/home/widgets/profile_header.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              const ProfileHeader(),
            ],
          ),
        ),
      ),
    );
  }
}