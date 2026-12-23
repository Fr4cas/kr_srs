import 'package:material_ui/material_ui.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('KR SRS'),
      ),
      body: const Center(
        child: Text('Welcome to KR SRS'),
      ),
    );
  }
}