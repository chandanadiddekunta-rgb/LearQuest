import 'package:flutter/material.dart';

class LifeProcessesSimulationScreen extends StatefulWidget {
  const LifeProcessesSimulationScreen({super.key});

  @override
  State<LifeProcessesSimulationScreen> createState() =>
      _LifeProcessesSimulationScreenState();
}

class _LifeProcessesSimulationScreenState
    extends State<LifeProcessesSimulationScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;

  double food = 0.6;
  double water = 0.6;
  double oxygen = 0.7;
  bool active = true;

  @override
  void initState() {
    super.initState();

    controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 5),
    )..repeat();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  void reset() {
    setState(() {
      food = 0.6;
      water = 0.6;
      oxygen = 0.7;
      active = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    final health = ((food + water + oxygen) / 3 * 100).round();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Life Processes Lab'),
        backgroundColor: Colors.teal,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Expanded(
            child: AnimatedBuilder(
              animation: controller,
              builder: (_, __) {
                return CustomPaint(
                  painter: LifePainter(
                    progress: active ? controller.value : 0,
                    health: health,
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
                  'Organism Health: $health%',
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Slider(
                  value: food,
                  onChanged: (v) => setState(() => food = v),
                  min: 0,
                  max: 1,
                  label: 'Nutrition',
                ),
                Slider(
                  value: water,
                  onChanged: (v) => setState(() => water = v),
                  min: 0,
                  max: 1,
                  label: 'Water',
                ),
                Slider(
                  value: oxygen,
                  onChanged: (v) => setState(() => oxygen = v),
                  min: 0,
                  max: 1,
                  label: 'Oxygen',
                ),
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: () =>
                            setState(() => active = !active),
                        icon: Icon(
                          active ? Icons.pause : Icons.play_arrow,
                        ),
                        label: Text(active ? 'Pause' : 'Play'),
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
                const SizedBox(height: 8),
                const Text(
                  'Living organisms need nutrition, respiration, transport, '
                  'excretion and other processes to stay alive.',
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

class LifePainter extends CustomPainter {
  final double progress;
  final int health;

  LifePainter({
    required this.progress,
    required this.health,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);

    final body = Paint()
      ..color = Color.lerp(
        Colors.red,
        Colors.green,
        health / 100,
      )!
      ..style = PaintingStyle.fill;

    canvas.drawCircle(center, 90, body);

    final processes = [
      ('Nutrition', Icons.restaurant),
      ('Respiration', Icons.air),
      ('Transport', Icons.water_drop),
      ('Excretion', Icons.delete_outline),
      ('Growth', Icons.trending_up),
    ];

    for (int i = 0; i < processes.length; i++) {
      final angle =
          (i / processes.length) * 6.283 + progress * 0.5;

      final pos = Offset(
        center.dx + 155 * MathHelper.cos(angle),
        center.dy + 155 * MathHelper.sin(angle),
      );

      canvas.drawCircle(
        pos,
        32,
        Paint()..color = Colors.white,
      );

      final iconPainter = TextPainter(
        text: TextSpan(
          text: String.fromCharCode(processes[i].$2.codePoint),
          style: TextStyle(
            fontFamily: processes[i].$2.fontFamily,
            fontSize: 26,
            color: Colors.teal,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();

      iconPainter.paint(
        canvas,
        Offset(
          pos.dx - iconPainter.width / 2,
          pos.dy - iconPainter.height / 2,
        ),
      );
    }
  }

  @override
  bool shouldRepaint(covariant LifePainter oldDelegate) => true;
}

class MathHelper {
  static double cos(double value) =>
      _cos(value);

  static double sin(double value) =>
      _sin(value);

  static double _cos(double value) {
    return value == 0 ? 1 : value.isNaN ? 0 : _Taylor.cos(value);
  }

  static double _sin(double value) {
    return value == 0 ? 0 : value.isNaN ? 0 : _Taylor.sin(value);
  }
}

class _Taylor {
  static double cos(double x) {
    double result = 1;
    double term = 1;

    for (int i = 1; i <= 12; i++) {
      term *= -x * x / ((2 * i - 1) * (2 * i));
      result += term;
    }

    return result;
  }

  static double sin(double x) {
    double result = x;
    double term = x;

    for (int i = 1; i <= 12; i++) {
      term *= -x * x / ((2 * i) * (2 * i + 1));
      result += term;
    }

    return result;
  }
}