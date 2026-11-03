import 'dart:math' as math;
import 'package:flutter/material.dart';

class CirculationSimulationScreen extends StatefulWidget {
  const CirculationSimulationScreen({super.key});

  @override
  State<CirculationSimulationScreen> createState() =>
      _CirculationSimulationScreenState();
}

class _CirculationSimulationScreenState
    extends State<CirculationSimulationScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;

  double heartRate = 72;
  bool running = true;

  @override
  void initState() {
    super.initState();

    controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  void reset() {
    setState(() {
      heartRate = 72;
      running = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Human Circulation Lab'),
        backgroundColor: Colors.red,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Expanded(
            child: AnimatedBuilder(
              animation: controller,
              builder: (_, __) {
                return CustomPaint(
                  painter: CirculationPainter(
                    progress: running ? controller.value : 0,
                    heartRate: heartRate,
                  ),
                  child: const SizedBox.expand(),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Text(
                  'Heart Rate: ${heartRate.round()} BPM',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                  ),
                ),
                Slider(
                  value: heartRate,
                  min: 40,
                  max: 160,
                  onChanged: (v) =>
                      setState(() => heartRate = v),
                ),
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () =>
                            setState(() => running = !running),
                        icon: Icon(
                          running ? Icons.pause : Icons.play_arrow,
                        ),
                        label: Text(running ? 'Pause' : 'Start'),
                      ),
                    ),
                    const SizedBox(width: 10),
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
                  'Blood circulates through the heart, lungs and body tissues.',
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

class CirculationPainter extends CustomPainter {
  final double progress;
  final double heartRate;

  CirculationPainter({
    required this.progress,
    required this.heartRate,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);

    final heart = Offset(center.dx, center.dy - 20);

    canvas.drawCircle(
      heart,
      55,
      Paint()..color = Colors.red.withAlpha(160),
    );

    final paths = [
      Path()
        ..moveTo(heart.dx, heart.dy)
        ..quadraticBezierTo(
          center.dx - 180,
          center.dy - 130,
          center.dx - 200,
          center.dy + 80,
        )
        ..quadraticBezierTo(
          center.dx - 100,
          center.dy + 180,
          heart.dx,
          heart.dy + 30,
        ),
      Path()
        ..moveTo(heart.dx, heart.dy)
        ..quadraticBezierTo(
          center.dx + 180,
          center.dy - 130,
          center.dx + 200,
          center.dy + 80,
        )
        ..quadraticBezierTo(
          center.dx + 100,
          center.dy + 180,
          heart.dx,
          heart.dy + 30,
        ),
    ];

    for (int i = 0; i < paths.length; i++) {
      canvas.drawPath(
        paths[i],
        Paint()
          ..color = i == 0 ? Colors.blue : Colors.red
          ..style = PaintingStyle.stroke
          ..strokeWidth = 8,
      );
    }

    final speed =
        (heartRate / 72).clamp(0.5, 2.0).toDouble();

    for (int i = 0; i < 12; i++) {
      final t = (progress * speed + i / 12) % 1;

      final x = center.dx +
          math.sin(t * math.pi * 2) * 190;

      final y = center.dy +
          math.cos(t * math.pi * 2) * 120;

      canvas.drawCircle(
        Offset(x, y),
        7,
        Paint()..color = Colors.red,
      );
    }

    final text = TextPainter(
      text: TextSpan(
        text: '${heartRate.round()} BPM',
        style: const TextStyle(
          color: Colors.white,
          fontSize: 16,
          fontWeight: FontWeight.bold,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();

    text.paint(
      canvas,
      Offset(
        heart.dx - text.width / 2,
        heart.dy - text.height / 2,
      ),
    );
  }

  @override
  bool shouldRepaint(covariant CirculationPainter oldDelegate) => true;
}