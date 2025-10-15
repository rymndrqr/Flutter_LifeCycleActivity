import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  final List<Map<String, String>> classes = [
    {'class': 'Yoga', 'schedule': 'Monday – 8:00 AM'},
    {'class': 'Zumba', 'schedule': 'Wednesday – 6:00 PM'},
    {'class': 'Pilates', 'schedule': 'Friday – 7:00 AM'},
    {'class': 'Spin Class', 'schedule': 'Saturday – 9:00 AM'},
  ];

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'ListCycle Activity',
      home: Scaffold(
        appBar: AppBar(
          title: const Text('Classes'),
          backgroundColor: Colors.teal,
        ),
        body: ListView.builder(
          itemCount: classes.length,
          itemBuilder: (context, index) {
            final item = classes[index];
            final className = item['class']!;
            final schedule = item['schedule']!;

            return Card(
              margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 16),
              child: ListTile(
                leading: const Icon(Icons.fitness_center),
                title: Text(className,
                  style:
                        const TextStyle(fontWeight: FontWeight.bold, fontSize: 18)),
                subtitle: Text(schedule),
                trailing: ElevatedButton(
                  onPressed: () {
                    ScaffoldMessenger.of(context).showSnackBar(
                      SnackBar(content: Text('You booked $className class!')),
                    );
                  },
                  child: const Text('Book'),
                ),
                onTap: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    SnackBar(
                      content: Text('You selected $className – $schedule.'),
                    ),
                  );
                },
              ),
            );
          },
        ),
      ),
    );
  }
}