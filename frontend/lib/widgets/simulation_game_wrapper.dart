import 'package:flutter/material.dart';

import '../screens/simulation_quiz_screen.dart';

class SimulationGameWrapper extends StatelessWidget {
  final String title;
  final Widget simulation;

  const SimulationGameWrapper({
    super.key,
    required this.title,
    required this.simulation,
  });

  Future<void> _finishSimulation(
    BuildContext context,
  ) async {
    final completed = await Navigator.push<bool>(
      context,
      MaterialPageRoute(
        builder: (_) => SimulationQuizScreen(
          title: title,
        ),
      ),
    );

    if (completed == true && context.mounted) {
      Navigator.pop(context);
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Stack(
        children: [
          Positioned.fill(
            child: simulation,
          ),

          Positioned(
            left: 16,
            right: 16,
            bottom: 12,
            child: SafeArea(
              child: SizedBox(
                height: 56,
                child: FilledButton.icon(
                  onPressed: () {
                    _finishSimulation(context);
                  },
                  icon: const Icon(
                    Icons.quiz_rounded,
                    size: 24,
                  ),
                  label: const Text(
                    'Finish Simulation & Take Quiz',
                    style: TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  style: FilledButton.styleFrom(
                    backgroundColor:
                        const Color(0xFF5B5FEF),
                    foregroundColor: Colors.white,
                    shape: RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.circular(18),
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}