import 'package:flutter/material.dart';

import '../models/subject.dart';
import 'topics_screen.dart';

class UnitsScreen extends StatelessWidget {
  final Subject subject;

  const UnitsScreen({
    super.key,
    required this.subject,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(subject.name),
      ),

      body: subject.units.isEmpty
          ? const Center(
              child: Text(
                'No units available yet.',
                style: TextStyle(
                  fontSize: 18,
                  fontWeight: FontWeight.w600,
                ),
              ),
            )
          : ListView.builder(
              padding: const EdgeInsets.all(20),
              itemCount: subject.units.length,

              itemBuilder: (context, index) {
                final unit = subject.units[index];

                return Card(
                  margin: const EdgeInsets.only(bottom: 14),

                  child: ListTile(
                    contentPadding: const EdgeInsets.all(18),

                    leading: CircleAvatar(
                      child: Text('${index + 1}'),
                    ),

                    title: Text(
                      unit.name,
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),

                    subtitle: Padding(
                      padding: const EdgeInsets.only(top: 6),
                      child: Text(unit.description),
                    ),

                    trailing: const Icon(
                      Icons.arrow_forward_ios,
                      size: 18,
                    ),

                    onTap: () {
                      Navigator.push(
                        context,
                        MaterialPageRoute(
                          builder: (_) => TopicsScreen(
                            unit: unit,
                          ),
                        ),
                      );
                    },
                  ),
                );
              },
            ),
    );
  }
}
