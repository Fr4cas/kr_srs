import 'package:material_ui/material_ui.dart';

class ForecastCard extends StatelessWidget {
  const ForecastCard({super.key});

  @override
  Widget build(BuildContext context) {
    const forecast = [
      ('Today', 12),
      ('Wed', 8),
      ('Thu', 15),
      ('Fri', 6),
      ('Sat', 10),
      ('Sun', 4),
      ('Mon', 9),
    ];

    return Card(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              'Study Forecast',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: forecast.map((day) {
                return Column(
                  children: [
                    Text(
                      day.$1,
                      style: const TextStyle(fontSize: 12),
                    ),
                    const SizedBox(height: 12),
                    CircleAvatar(
                      radius: 17,
                      backgroundColor: Colors.deepPurple.shade50,
                      child: Text(
                        '${day.$2}',
                        style: const TextStyle(
                          fontWeight: FontWeight.bold,
                          fontSize: 12,
                        ),
                      ),
                    ),
                  ],
                );
              }).toList(),
            ),
          ],
        ),
      ),
    );
  }
}