import 'dart:math' as math;
import 'package:flutter/material.dart';

class GravitationSimulationScreen extends StatefulWidget {
  const GravitationSimulationScreen({super.key});

  @override
  State<GravitationSimulationScreen> createState() =>
      _GravitationSimulationScreenState();
}

class _GravitationSimulationScreenState
    extends State<GravitationSimulationScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  double height = 50;
  double gravity = 9.8;
  double mass = 1;
  bool running = false;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void start() {
    setState(() => running = true);
    _controller.forward(from: 0);
  }

  void reset() {
    _controller.stop();
    setState(() {
      height = 50;
      gravity = 9.8;
      mass = 1;
      running = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final fallTime = math.sqrt(2 * height / gravity);
    final velocity = gravity * fallTime;
    final potentialEnergy = mass * gravity * height;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Gravitation & Free-Fall'),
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
                Container(
                  height: 360,
                  decoration: BoxDecoration(
                    color: Theme.of(context)
                        .colorScheme
                        .surfaceContainerHighest,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: CustomPaint(
                    painter: _GravityPainter(
                      progress: _controller.value,
                      height: height,
                    ),
                    child: const SizedBox.expand(),
                  ),
                ),
                const SizedBox(height: 16),
                _slider(
                  'Drop Height',
                  '${height.toStringAsFixed(0)} m',
                  height,
                  10,
                  100,
                  (v) => setState(() => height = v),
                ),
                _slider(
                  'Gravity',
                  '${gravity.toStringAsFixed(1)} m/s²',
                  gravity,
                  1.6,
                  24.8,
                  (v) => setState(() => gravity = v),
                ),
                _slider(
                  'Mass',
                  '${mass.toStringAsFixed(1)} kg',
                  mass,
                  0.5,
                  10,
                  (v) => setState(() => mass = v),
                ),
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: start,
                        icon: const Icon(Icons.play_arrow),
                        label: const Text('Drop Object'),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                _result('Fall Time', '${fallTime.toStringAsFixed(2)} s'),
                _result(
                  'Impact Velocity',
                  '${velocity.toStringAsFixed(2)} m/s',
                ),
                _result(
                  'Potential Energy',
                  '${potentialEnergy.toStringAsFixed(1)} J',
                ),
                const Card(
                  child: Padding(
                    padding: EdgeInsets.all(16),
                    child: Text(
                      'For ideal free fall, acceleration is approximately '
                      'constant and equal to g. The simplified equations '
                      'used here include h = ½gt² and v = gt.',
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

  Widget _result(String title, String value) {
    return Card(
      child: ListTile(
        title: Text(title),
        trailing: Text(
          value,
          style: const TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}

class _GravityPainter extends CustomPainter {
  final double progress;
  final double height;

  _GravityPainter({
    required this.progress,
    required this.height,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final groundY = size.height - 40;
    final topY = 40.0;

    final linePaint = Paint()
      ..color = Colors.grey
      ..strokeWidth = 3;

    canvas.drawLine(
      Offset(size.width / 2, topY),
      Offset(size.width / 2, groundY),
      linePaint,
    );

    final usableHeight = groundY - topY;

    final y = topY + usableHeight * progress;

    canvas.drawCircle(
      Offset(size.width / 2, y),
      22,
      Paint()..color = Colors.orange,
    );

    canvas.drawRect(
      Rect.fromLTWH(
        0,
        groundY,
        size.width,
        size.height - groundY,
      ),
      Paint()..color = Colors.green,
    );

    final textPainter = TextPainter(
      text: TextSpan(
        text: '${height.toStringAsFixed(0)} m',
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),
      textDirection: TextDirection.ltr,
    );

    textPainter.layout();
    textPainter.paint(
      canvas,
      Offset(15, topY + 20),
    );
  }

  @override
  bool shouldRepaint(covariant _GravityPainter oldDelegate) => true;
}