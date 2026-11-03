import 'dart:math' as math;
import 'package:flutter/material.dart';

class NervousSystemSimulationScreen extends StatefulWidget {
  const NervousSystemSimulationScreen({super.key});

  @override
  State<NervousSystemSimulationScreen> createState() =>
      _NervousSystemSimulationScreenState();
}

class _NervousSystemSimulationScreenState
    extends State<NervousSystemSimulationScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;

  double stimulus = 0.6;
  bool running = true;

  @override
  void initState() {
    super.initState();

    controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    )..repeat();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  void reset() {
    setState(() {
      stimulus = 0.6;
      running = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    final speed = (stimulus * 100).round();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Nervous System Explorer'),
        backgroundColor: Colors.deepPurple,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Expanded(
            child: AnimatedBuilder(
              animation: controller,
              builder: (_, __) {
                return CustomPaint(
                  painter: NervousPainter(
                    progress: running ? controller.value : 0,
                    stimulus: stimulus,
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
                  'Stimulus Strength: $speed%',
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Slider(
                  value: stimulus,
                  min: 0,
                  max: 1,
                  onChanged: (v) =>
                      setState(() => stimulus = v),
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
                  'A nerve impulse travels from a receptor through neurons '
                  'to the central nervous system and then to an effector.',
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

class NervousPainter extends CustomPainter {
  final double progress;
  final double stimulus;

  NervousPainter({
    required this.progress,
    required this.stimulus,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final y = size.height / 2;

    final points = [
      Offset(size.width * 0.15, y),
      Offset(size.width * 0.38, y),
      Offset(size.width * 0.62, y),
      Offset(size.width * 0.85, y),
    ];

    for (int i = 0; i < points.length - 1; i++) {
      canvas.drawLine(
        points[i],
        points[i + 1],
        Paint()
          ..color = Colors.deepPurple
          ..strokeWidth = 8,
      );
    }

    for (final point in points) {
      canvas.drawCircle(
        point,
        35,
        Paint()..color = Colors.deepPurple.withAlpha(100),
      );
    }

    final moving =
        (progress * 3) % 1;

    final index =
        (moving * (points.length - 1)).floor();

    final local =
        moving * (points.length - 1) - index;

    final start = points[index];
    final end = points[
        math.min(index + 1, points.length - 1)];

    final position = Offset(
      start.dx + (end.dx - start.dx) * local,
      start.dy + (end.dy - start.dy) * local,
    );

    canvas.drawCircle(
      position,
      12 + stimulus * 8,
      Paint()..color = Colors.orange,
    );

    final labels = [
      'Receptor',
      'Sensory Neuron',
      'CNS',
      'Effector',
    ];

    for (int i = 0; i < points.length; i++) {
      final tp = TextPainter(
        text: TextSpan(
          text: labels[i],
          style: const TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 12,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();

      tp.paint(
        canvas,
        Offset(
          points[i].dx - tp.width / 2,
          points[i].dy + 45,
        ),
      );
    }
  }

  @override
  bool shouldRepaint(covariant NervousPainter oldDelegate) => true;
}