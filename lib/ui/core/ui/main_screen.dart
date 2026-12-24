import 'package:material_ui/material_ui.dart';
import 'package:kr_srs/ui/home/widgets/home_screen.dart';

class MainScreen extends StatelessWidget {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return const Scaffold(
      body: HomeScreen(),
    );
  }
}