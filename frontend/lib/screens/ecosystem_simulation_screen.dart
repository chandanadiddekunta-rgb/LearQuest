import 'package:flutter/material.dart';

class EcosystemSimulationScreen extends StatefulWidget {
  const EcosystemSimulationScreen({super.key});

  @override
  State<EcosystemSimulationScreen> createState() =>
      _EcosystemSimulationScreenState();
}

class _EcosystemSimulationScreenState
    extends State<EcosystemSimulationScreen> {
  double plants = 0.7;
  double herbivores = 0.5;
  double carnivores = 0.3;

  void reset() {
    setState(() {
      plants = 0.7;
      herbivores = 0.5;
      carnivores = 0.3;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Ecosystem Explorer'),
        backgroundColor: Colors.green.shade700,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Expanded(
            child: CustomPaint(
              painter: EcosystemPainter(
                plants: plants,
                herbivores: herbivores,
                carnivores: carnivores,
              ),
              child: const SizedBox.expand(),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                _slider(
                  'Plants',
                  plants,
                  (v) => setState(() => plants = v),
                ),
                _slider(
                  'Herbivores',
                  herbivores,
                  (v) => setState(() => herbivores = v),
                ),
                _slider(
                  'Carnivores',
                  carnivores,
                  (v) => setState(() => carnivores = v),
                ),
                OutlinedButton.icon(
                  onPressed: reset,
                  icon: const Icon(Icons.refresh),
                  label: const Text('Reset'),
                ),
                const Text(
                  'Change population levels and observe how producers, '
                  'consumers and predators interact in an ecosystem.',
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
          width: 100,
          child: Text(title),
        ),
        Expanded(
          child: Slider(
            value: value,
            min: 0,
            max: 1,
            onChanged: onChanged,
          ),
        ),
        Text('${(value * 100).round()}%'),
      ],
    );
  }
}

class EcosystemPainter extends CustomPainter {
  final double plants;
  final double herbivores;
  final double carnivores;

  EcosystemPainter({
    required this.plants,
    required this.herbivores,
    required this.carnivores,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final width = size.width;

    final levels = [
      ('PRODUCERS', plants, Colors.green),
      ('HERBIVORES', herbivores, Colors.orange),
      ('CARNIVORES', carnivores, Colors.red),
    ];

    for (int i = 0; i < levels.length; i++) {
      final y = 100.0 + i * 120;

      final count =
          (levels[i].$2 * 10).round().clamp(1, 10);

      final spacing = width / (count + 1);

      for (int j = 0; j < count; j++) {
        canvas.drawCircle(
          Offset(
            spacing * (j + 1),
            y,
          ),
          25,
          Paint()..color = levels[i].$3.withAlpha(160),
        );
      }

      final text = TextPainter(
        text: TextSpan(
          text: levels[i].$1,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 15,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();

      text.paint(
        canvas,
        Offset(
          width / 2 - text.width / 2,
          y + 38,
        ),
      );
    }

    for (int i = 0; i < 2; i++) {
      canvas.drawLine(
        Offset(width / 2, 135 + i * 120),
        Offset(width / 2, 185 + i * 120),
        Paint()
          ..color = Colors.black54
          ..strokeWidth = 3,
        );
      }
  }

  @override
  bool shouldRepaint(covariant EcosystemPainter oldDelegate) => true;
}