import 'package:flutter/material.dart';

class RespirationSimulationScreen extends StatefulWidget {
  const RespirationSimulationScreen({super.key});

  @override
  State<RespirationSimulationScreen> createState() =>
      _RespirationSimulationScreenState();
}

class _RespirationSimulationScreenState
    extends State<RespirationSimulationScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;

  double oxygen = 0.7;
  double glucose = 0.8;
  bool running = true;

  @override
  void initState() {
    super.initState();

    controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat();
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  void reset() {
    setState(() {
      oxygen = 0.7;
      glucose = 0.8;
      running = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    final energy = (oxygen * glucose * 100).round();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Human Respiration Lab'),
        backgroundColor: Colors.blue,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Expanded(
            child: AnimatedBuilder(
              animation: controller,
              builder: (_, __) {
                return CustomPaint(
                  painter: RespirationPainter(
                    progress: running ? controller.value : 0,
                    energy: energy,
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
                  'Energy Production: $energy%',
                  style: const TextStyle(
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                Slider(
                  value: oxygen,
                  min: 0,
                  max: 1,
                  onChanged: (v) => setState(() => oxygen = v),
                  label: 'Oxygen',
                ),
                Slider(
                  value: glucose,
                  min: 0,
                  max: 1,
                  onChanged: (v) => setState(() => glucose = v),
                  label: 'Glucose',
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
                  'Aerobic respiration uses oxygen and glucose to release energy.',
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

class RespirationPainter extends CustomPainter {
  final double progress;
  final int energy;

  RespirationPainter({
    required this.progress,
    required this.energy,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);

    canvas.drawCircle(
      center,
      105,
      Paint()..color = Colors.lightBlue.withAlpha(70),
    );

    final labels = [
      'O₂',
      'GLUCOSE',
      'CELL',
      'ENERGY',
      'CO₂',
    ];

    for (int i = 0; i < labels.length; i++) {
      final angle =
          i * 1.256 + progress * 6.28;

      final point = Offset(
        center.dx + 150 * _cos(angle),
        center.dy + 150 * _sin(angle),
      );

      canvas.drawCircle(
        point,
        30,
        Paint()..color = Colors.white,
      );

      final tp = TextPainter(
        text: TextSpan(
          text: labels[i],
          style: const TextStyle(
            color: Colors.blue,
            fontWeight: FontWeight.bold,
            fontSize: 12,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();

      tp.paint(
        canvas,
        Offset(
          point.dx - tp.width / 2,
          point.dy - tp.height / 2,
        ),
      );
    }

    final tp = TextPainter(
      text: TextSpan(
        text: '$energy%',
        style: const TextStyle(
          fontSize: 28,
          fontWeight: FontWeight.bold,
          color: Colors.blue,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();

    tp.paint(
      canvas,
      Offset(
        center.dx - tp.width / 2,
        center.dy - tp.height / 2,
      ),
    );
  }

  double _cos(double x) {
    return _seriesCos(x);
  }

  double _sin(double x) {
    return _seriesSin(x);
  }

  double _seriesCos(double x) {
    double r = 1;
    double t = 1;

    for (int i = 1; i <= 10; i++) {
      t *= -x * x / ((2 * i - 1) * (2 * i));
      r += t;
    }

    return r;
  }

  double _seriesSin(double x) {
    double r = x;
    double t = x;

    for (int i = 1; i <= 10; i++) {
      t *= -x * x / ((2 * i) * (2 * i + 1));
      r += t;
    }

    return r;
  }

  @override
  bool shouldRepaint(covariant RespirationPainter oldDelegate) => true;
}