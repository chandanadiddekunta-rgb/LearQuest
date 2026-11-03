import 'dart:math' as math;
import 'package:flutter/material.dart';

class PlantCoordinationSimulationScreen extends StatefulWidget {
  const PlantCoordinationSimulationScreen({super.key});

  @override
  State<PlantCoordinationSimulationScreen> createState() =>
      _PlantCoordinationSimulationScreenState();
}

class _PlantCoordinationSimulationScreenState
    extends State<PlantCoordinationSimulationScreen> {
  double lightDirection = 0.5;
  double water = 0.6;
  bool showHormoneFlow = true;

  void reset() {
    setState(() {
      lightDirection = 0.5;
      water = 0.6;
      showHormoneFlow = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Plant Control & Coordination'),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Expanded(
            child: CustomPaint(
              painter: PlantPainter(
                lightDirection: lightDirection,
                water: water,
                showHormoneFlow: showHormoneFlow,
              ),
              child: const SizedBox.expand(),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Text(
                  'Light Direction: ${(lightDirection * 360).round()}°',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                Slider(
                  value: lightDirection,
                  min: 0,
                  max: 1,
                  onChanged: (v) =>
                      setState(() => lightDirection = v),
                ),
                Text(
                  'Water Availability: ${(water * 100).round()}%',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                Slider(
                  value: water,
                  onChanged: (v) => setState(() => water = v),
                ),
                SwitchListTile(
                  title: const Text('Show hormone movement'),
                  value: showHormoneFlow,
                  onChanged: (v) =>
                      setState(() => showHormoneFlow = v),
                ),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed: reset,
                        icon: const Icon(Icons.refresh),
                        label: const Text('Reset'),
                      ),
                    ),
                  ],
                ),
                const Text(
                  'Plants respond to light, gravity, water and chemical '
                  'signals such as plant hormones.',
                  textAlign: TextAlign.center,
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class PlantPainter extends CustomPainter {
  final double lightDirection;
  final double water;
  final bool showHormoneFlow;

  PlantPainter({
    required this.lightDirection,
    required this.water,
    required this.showHormoneFlow,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final groundY = size.height * 0.65;
    final x = size.width / 2;

    final stemHeight =
        150 + water * 80;

    final stemTop = Offset(
      x + (lightDirection - 0.5) * 100,
      groundY - stemHeight,
    );

    canvas.drawLine(
      Offset(x, groundY),
      stemTop,
      Paint()
        ..color = Colors.green.shade700
        ..strokeWidth = 12,
    );

    final leafPaint = Paint()
      ..color = Colors.green.shade400;

    final leaves = [
      Offset(x - 45, groundY - stemHeight * 0.35),
      Offset(x + 45, groundY - stemHeight * 0.5),
      Offset(x - 55, groundY - stemHeight * 0.7),
      Offset(x + 50, groundY - stemHeight * 0.8),
    ];

    for (final leaf in leaves) {
      canvas.drawOval(
        Rect.fromCenter(
          center: leaf,
          width: 85,
          height: 38,
        ),
        leafPaint,
      );
    }

    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(x, groundY + 35),
        width: 160,
        height: 70,
      ),
      Paint()..color = Colors.brown.shade400,
    );

    if (showHormoneFlow) {
      for (int i = 0; i < 8; i++) {
        final y =
            groundY - (i * stemHeight / 8);

        canvas.drawCircle(
          Offset(x, y),
          6,
          Paint()..color = Colors.orange,
        );
      }
    }

    final lightX = size.width * lightDirection;

    canvas.drawCircle(
      Offset(lightX, 80),
      35,
      Paint()..color = Colors.amber,
    );

    final text = TextPainter(
      text: const TextSpan(
        text: 'LIGHT',
        style: TextStyle(
          fontWeight: FontWeight.bold,
          color: Colors.orange,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();

    text.paint(
      canvas,
      Offset(lightX - text.width / 2, 125),
    );

    final angle =
        (lightDirection - 0.5) * math.pi / 5;

    canvas.drawLine(
      Offset(lightX, 115),
      Offset(
        stemTop.dx,
        stemTop.dy,
      ),
      Paint()
        ..color = Colors.orange.withAlpha(120)
        ..strokeWidth = 3,
    );

    angle;
  }

  @override
  bool shouldRepaint(covariant PlantPainter oldDelegate) => true;
}