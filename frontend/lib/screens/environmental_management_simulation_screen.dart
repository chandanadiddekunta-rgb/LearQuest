import 'package:flutter/material.dart';

class EnvironmentalManagementSimulationScreen extends StatefulWidget {
  const EnvironmentalManagementSimulationScreen({super.key});

  @override
  State<EnvironmentalManagementSimulationScreen> createState() =>
      _EnvironmentalManagementSimulationScreenState();
}

class _EnvironmentalManagementSimulationScreenState
    extends State<EnvironmentalManagementSimulationScreen> {
  double forest = 0.7;
  double pollution = 0.3;
  double wasteManagement = 0.6;
  double renewableEnergy = 0.5;

  void reset() {
    setState(() {
      forest = 0.7;
      pollution = 0.3;
      wasteManagement = 0.6;
      renewableEnergy = 0.5;
    });
  }

  @override
  Widget build(BuildContext context) {
    final sustainability =
        ((forest +
                    wasteManagement +
                    renewableEnergy +
                    (1 - pollution)) /
                4 *
                100)
            .round();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Environmental Management'),
        backgroundColor: Colors.teal.shade700,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Expanded(
            child: CustomPaint(
              painter: EnvironmentPainter(
                forest: forest,
                pollution: pollution,
                wasteManagement: wasteManagement,
                renewableEnergy: renewableEnergy,
              ),
              child: const SizedBox.expand(),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Text(
                  'Sustainability: $sustainability%',
                  style: const TextStyle(
                    fontSize: 22,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                _slider(
                  'Forest',
                  forest,
                  (v) => setState(() => forest = v),
                ),
                _slider(
                  'Pollution',
                  pollution,
                  (v) => setState(() => pollution = v),
                ),
                _slider(
                  'Waste Management',
                  wasteManagement,
                  (v) => setState(() => wasteManagement = v),
                ),
                _slider(
                  'Renewable Energy',
                  renewableEnergy,
                  (v) => setState(() => renewableEnergy = v),
                ),
                OutlinedButton.icon(
                  onPressed: reset,
                  icon: const Icon(Icons.refresh),
                  label: const Text('Reset'),
                ),
                const Text(
                  'Experiment with conservation, pollution control, '
                  'waste management and renewable energy.',
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _slider(
    String title,
    double value,
    ValueChanged<double> onChanged,
  ) {
    return Row(
      children: [
        SizedBox(
          width: 125,
          child: Text(title),
        ),
        Expanded(
          child: Slider(
            value: value,
            onChanged: onChanged,
          ),
        ),
      ],
    );
  }
}

class EnvironmentPainter extends CustomPainter {
  final double forest;
  final double pollution;
  final double wasteManagement;
  final double renewableEnergy;

  EnvironmentPainter({
    required this.forest,
    required this.pollution,
    required this.wasteManagement,
    required this.renewableEnergy,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(
      size.width / 2,
      size.height / 2,
    );

    final score =
        (forest +
                wasteManagement +
                renewableEnergy +
                (1 - pollution)) /
            4;

    final radius = 70 + score * 70;

    canvas.drawCircle(
      center,
      radius,
      Paint()
        ..color = Color.lerp(
          Colors.red,
          Colors.green,
          score,
        )!,
    );

    final items = [
      ('Forest', forest, Colors.green),
      ('Pollution', pollution, Colors.red),
      ('Waste', wasteManagement, Colors.orange),
      ('Energy', renewableEnergy, Colors.blue),
    ];

    for (int i = 0; i < items.length; i++) {
      final x =
          70 + i * (size.width - 140) / 3;

      final height =
          50 + items[i].$2 * 140;

      canvas.drawRect(
        Rect.fromLTWH(
          x - 20,
          size.height * 0.65 - height,
          40,
          height,
        ),
        Paint()..color = items[i].$3,
      );

      final text = TextPainter(
        text: TextSpan(
          text: items[i].$1,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 11,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();

      text.paint(
        canvas,
        Offset(
          x - text.width / 2,
          size.height * 0.65 + 10,
        ),
      );
    }

    final title = TextPainter(
      text: const TextSpan(
        text: 'PLANET HEALTH',
        style: TextStyle(
          fontSize: 20,
          fontWeight: FontWeight.bold,
          color: Colors.white,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();

    title.paint(
      canvas,
      Offset(
        center.dx - title.width / 2,
        center.dy - title.height / 2,
      ),
    );
  }

  @override
  bool shouldRepaint(
    covariant EnvironmentPainter oldDelegate,
  ) =>
      true;
}