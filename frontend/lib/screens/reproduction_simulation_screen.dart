import 'package:flutter/material.dart';

class ReproductionSimulationScreen extends StatefulWidget {
  const ReproductionSimulationScreen({super.key});

  @override
  State<ReproductionSimulationScreen> createState() =>
      _ReproductionSimulationScreenState();
}

class _ReproductionSimulationScreenState
    extends State<ReproductionSimulationScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController controller;

  double spermCount = 0.6;
  double eggAvailability = 0.7;
  bool running = true;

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
      spermCount = 0.6;
      eggAvailability = 0.7;
      running = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    final chance =
        (spermCount * eggAvailability * 100).round();

    return Scaffold(
      appBar: AppBar(
        title: const Text('Reproduction Explorer'),
        backgroundColor: Colors.pink,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Expanded(
            child: AnimatedBuilder(
              animation: controller,
              builder: (_, __) {
                return CustomPaint(
                  painter: ReproductionPainter(
                    progress: running ? controller.value : 0,
                    spermCount: spermCount,
                    eggAvailability: eggAvailability,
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
                  'Simulation Index: $chance%',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 20,
                  ),
                ),
                Slider(
                  value: spermCount,
                  onChanged: (v) =>
                      setState(() => spermCount = v),
                ),
                Slider(
                  value: eggAvailability,
                  onChanged: (v) =>
                      setState(() => eggAvailability = v),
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
                  'Explore the basic sequence of reproduction: gametes, '
                  'fertilisation and development.',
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

class ReproductionPainter extends CustomPainter {
  final double progress;
  final double spermCount;
  final double eggAvailability;

  ReproductionPainter({
    required this.progress,
    required this.spermCount,
    required this.eggAvailability,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);

    canvas.drawCircle(
      center,
      55,
      Paint()..color = Colors.orange.withAlpha(100),
    );

    for (int i = 0; i < 20; i++) {
      final x =
          60 + ((i * 47) % size.width.toInt());

      final y =
          100 + ((i * 83) % (size.height - 200).toInt());

      final travel =
          (progress + i / 20) % 1;

      final dx =
          x + (center.dx - x) * travel;

      final dy =
          y + (center.dy - y) * travel;

      canvas.drawCircle(
        Offset(dx, dy),
        4 + spermCount * 4,
        Paint()..color = Colors.blue,
      );
    }

    final tp = TextPainter(
      text: const TextSpan(
        text: 'EGG',
        style: TextStyle(
          fontWeight: FontWeight.bold,
          color: Colors.deepOrange,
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

  @override
  bool shouldRepaint(covariant ReproductionPainter oldDelegate) => true;
}