import 'dart:math' as math;
import 'package:flutter/material.dart';

class HeatEnergySimulationScreen extends StatefulWidget {
  const HeatEnergySimulationScreen({super.key});

  @override
  State<HeatEnergySimulationScreen> createState() =>
      _HeatEnergySimulationScreenState();
}

class _HeatEnergySimulationScreenState
    extends State<HeatEnergySimulationScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  double temperature = 50;
  double mass = 2;
  double specificHeat = 1;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void reset() {
    setState(() {
      temperature = 50;
      mass = 2;
      specificHeat = 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    final energy = mass * specificHeat * temperature;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Heat & Energy Lab'),
        actions: [
          IconButton(
            onPressed: reset,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                const Card(
                  child: Padding(
                    padding: EdgeInsets.all(16),
                    child: Text(
                      'Explore how temperature, mass and specific heat '
                      'affect the thermal energy of a substance.',
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Container(
                  height: 300,
                  decoration: BoxDecoration(
                    color: Theme.of(context)
                        .colorScheme
                        .surfaceContainerHighest,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: CustomPaint(
                    painter: _HeatPainter(
                      temperature: temperature,
                      phase: _controller.value,
                    ),
                    child: const SizedBox.expand(),
                  ),
                ),
                const SizedBox(height: 16),
                _slider(
                  'Temperature',
                  '${temperature.toStringAsFixed(0)} °C',
                  temperature,
                  0,
                  100,
                  (v) => setState(() => temperature = v),
                ),
                _slider(
                  'Mass',
                  '${mass.toStringAsFixed(1)} kg',
                  mass,
                  0.5,
                  5,
                  (v) => setState(() => mass = v),
                ),
                _slider(
                  'Specific Heat',
                  specificHeat.toStringAsFixed(1),
                  specificHeat,
                  0.5,
                  3,
                  (v) => setState(() => specificHeat = v),
                ),
                Card(
                  child: ListTile(
                    title: const Text('Thermal Energy'),
                    trailing: Text(
                      '${energy.toStringAsFixed(1)} units',
                      style: const TextStyle(
                        fontSize: 18,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                const Card(
                  child: Padding(
                    padding: EdgeInsets.all(16),
                    child: Text(
                      'The simplified relationship used here is '
                      'Q = mcΔT. Increasing mass or specific heat increases '
                      'the amount of energy required for a given temperature '
                      'change.',
                    ),
                  ),
                ),
              ],
            ),
          );
        },
      ),
    );
  }

  Widget _slider(
    String title,
    String value,
    double current,
    double min,
    double max,
    ValueChanged<double> onChanged,
  ) {
    return Column(
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Text(
              title,
              style: const TextStyle(fontWeight: FontWeight.bold),
            ),
            Text(value),
          ],
        ),
        Slider(
          value: current,
          min: min,
          max: max,
          onChanged: onChanged,
        ),
      ],
    );
  }
}

class _HeatPainter extends CustomPainter {
  final double temperature;
  final double phase;

  _HeatPainter({
    required this.temperature,
    required this.phase,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);

    final potPaint = Paint()
      ..color = Colors.grey
      ..style = PaintingStyle.fill;

    canvas.drawRect(
      Rect.fromCenter(
        center: center + const Offset(0, 45),
        width: 180,
        height: 110,
      ),
      potPaint,
    );

    final liquidPaint = Paint()
      ..color = Color.lerp(
        Colors.blue,
        Colors.red,
        temperature / 100,
      )!;

    canvas.drawRect(
      Rect.fromCenter(
        center: center + const Offset(0, 50),
        width: 155,
        height: 85,
      ),
      liquidPaint,
    );

    final particlePaint = Paint()..color = Colors.white;

    for (int i = 0; i < 20; i++) {
      final x = center.dx - 65 + (i * 31) % 130;
      final y = center.dy + 20 +
          ((i * 17 + phase * 100) % 60);

      canvas.drawCircle(
        Offset(x, y),
        3 + temperature / 40,
        particlePaint,
      );
    }

    final flamePaint = Paint()
      ..color = Colors.orange;

    for (int i = 0; i < 3; i++) {
      final x = center.dx - 45 + i * 45;
      final height =
          30 + math.sin(phase * math.pi * 2 + i) * 10;

      canvas.drawCircle(
        Offset(x, center.dy + 125 - height),
        15,
        flamePaint,
      );
    }
  }

  @override
  bool shouldRepaint(covariant _HeatPainter oldDelegate) => true;
}