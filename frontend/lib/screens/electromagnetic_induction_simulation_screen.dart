import 'dart:math' as math;
import 'package:flutter/material.dart';

class ElectromagneticInductionSimulationScreen
    extends StatefulWidget {
  const ElectromagneticInductionSimulationScreen({super.key});

  @override
  State<ElectromagneticInductionSimulationScreen> createState() =>
      _ElectromagneticInductionSimulationScreenState();
}

class _ElectromagneticInductionSimulationScreenState
    extends State<ElectromagneticInductionSimulationScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  double speed = 0.6;
  double magnetStrength = 0.7;
  bool reversed = false;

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
      speed = 0.6;
      magnetStrength = 0.7;
      reversed = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final emf = speed * magnetStrength * 12;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Electromagnetic Induction'),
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
                      'Move the magnet relative to the coil and observe '
                      'the induced current and galvanometer response.',
                    ),
                  ),
                ),
                const SizedBox(height: 16),
                Container(
                  height: 330,
                  decoration: BoxDecoration(
                    color: Theme.of(context)
                        .colorScheme
                        .surfaceContainerHighest,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: CustomPaint(
                    painter: _InductionPainter(
                      phase: _controller.value,
                      speed: speed,
                      strength: magnetStrength,
                      reversed: reversed,
                    ),
                    child: const SizedBox.expand(),
                  ),
                ),
                const SizedBox(height: 16),
                _control(
                  'Magnet Speed',
                  '${(speed * 100).toStringAsFixed(0)}%',
                  speed,
                  0,
                  1,
                  (v) => setState(() => speed = v),
                ),
                _control(
                  'Magnet Strength',
                  '${(magnetStrength * 100).toStringAsFixed(0)}%',
                  magnetStrength,
                  0.1,
                  1,
                  (v) => setState(() => magnetStrength = v),
                ),
                SwitchListTile(
                  title: const Text('Reverse Magnet'),
                  value: reversed,
                  onChanged: (v) => setState(() => reversed = v),
                ),
                Card(
                  child: ListTile(
                    title: const Text('Induced EMF'),
                    trailing: Text(
                      '${emf.toStringAsFixed(2)} V',
                      style: const TextStyle(
                        fontSize: 20,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ),
                const Card(
                  child: Padding(
                    padding: EdgeInsets.all(16),
                    child: Text(
                      'Faraday’s law tells us that changing magnetic flux '
                      'through a coil can induce an electromotive force. '
                      'Increasing the rate of change generally increases '
                      'the induced EMF.',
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

  Widget _control(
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

class _InductionPainter extends CustomPainter {
  final double phase;
  final double speed;
  final double strength;
  final bool reversed;

  _InductionPainter({
    required this.phase,
    required this.speed,
    required this.strength,
    required this.reversed,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final centerY = size.height / 2;
    final coilX = size.width * 0.62;

    final coilPaint = Paint()
      ..color = Colors.orange
      ..style = PaintingStyle.stroke
      ..strokeWidth = 5;

    for (int i = 0; i < 8; i++) {
      canvas.drawOval(
        Rect.fromCenter(
          center: Offset(coilX + i * 8, centerY),
          width: 75,
          height: 190,
        ),
        coilPaint,
      );
    }

    final movement =
        math.sin(phase * math.pi * 2) * speed * 90;

    final magnetX = size.width * 0.30 + movement;

    final magnetPaint = Paint()
      ..color = reversed ? Colors.blue : Colors.red;

    canvas.drawRect(
      Rect.fromCenter(
        center: Offset(magnetX, centerY),
        width: 100,
        height: 60,
      ),
      magnetPaint,
    );

    final polePaint = Paint()
      ..color = reversed ? Colors.red : Colors.blue;

    canvas.drawRect(
      Rect.fromCenter(
        center: Offset(magnetX + 45, centerY),
        width: 10,
        height: 60,
      ),
      polePaint,
    );

    final currentPaint = Paint()
      ..color = Colors.green
      ..strokeWidth = 4;

    final current = speed * strength;

    for (int i = 0; i < 5; i++) {
      final y = centerY - 70 + i * 35;
      canvas.drawLine(
        Offset(coilX - 45, y),
        Offset(
          coilX - 45 + math.sin(phase * math.pi * 2) * 20 * current,
          y,
        ),
        currentPaint,
      );
    }

    final meterCenter = Offset(size.width * 0.2, 70);

    canvas.drawCircle(
      meterCenter,
      45,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 4
        ..color = Colors.grey,
    );

    final needleAngle =
        -math.pi / 2 + current * math.pi * 0.7;

    canvas.drawLine(
      meterCenter,
      meterCenter +
          Offset(
            math.cos(needleAngle) * 30,
            math.sin(needleAngle) * 30,
          ),
      Paint()
        ..color = Colors.red
        ..strokeWidth = 4,
    );
  }

  @override
  bool shouldRepaint(covariant _InductionPainter oldDelegate) => true;
}