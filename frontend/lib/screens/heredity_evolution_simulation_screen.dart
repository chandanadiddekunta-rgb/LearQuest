import 'package:flutter/material.dart';

class HeredityEvolutionSimulationScreen extends StatefulWidget {
  const HeredityEvolutionSimulationScreen({super.key});

  @override
  State<HeredityEvolutionSimulationScreen> createState() =>
      _HeredityEvolutionSimulationScreenState();
}

class _HeredityEvolutionSimulationScreenState
    extends State<HeredityEvolutionSimulationScreen> {
  double dominant = 0.5;
  double mutation = 0.1;
  bool showGenes = true;

  void reset() {
    setState(() {
      dominant = 0.5;
      mutation = 0.1;
      showGenes = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    final recessive = 1 - dominant;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Heredity & Evolution'),
        backgroundColor: Colors.indigo,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Expanded(
            child: CustomPaint(
              painter: HeredityPainter(
                dominant: dominant,
                recessive: recessive,
                mutation: mutation,
                showGenes: showGenes,
              ),
              child: const SizedBox.expand(),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Text(
                  'Dominant Trait: ${(dominant * 100).round()}%',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                Slider(
                  value: dominant,
                  onChanged: (v) =>
                      setState(() => dominant = v),
                ),
                Text(
                  'Mutation Rate: ${(mutation * 100).round()}%',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                Slider(
                  value: mutation,
                  min: 0,
                  max: 0.5,
                  onChanged: (v) =>
                      setState(() => mutation = v),
                ),
                SwitchListTile(
                  title: const Text('Show genetic information'),
                  value: showGenes,
                  onChanged: (v) =>
                      setState(() => showGenes = v),
                ),
                OutlinedButton.icon(
                  onPressed: reset,
                  icon: const Icon(Icons.refresh),
                  label: const Text('Reset'),
                ),
                const Text(
                  'Explore inheritance, variation and how changes in '
                  'populations can contribute to evolution.',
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

class HeredityPainter extends CustomPainter {
  final double dominant;
  final double recessive;
  final double mutation;
  final bool showGenes;

  HeredityPainter({
    required this.dominant,
    required this.recessive,
    required this.mutation,
    required this.showGenes,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);

    final colors = [
      Colors.blue,
      Colors.green,
      Colors.orange,
      Colors.purple,
    ];

    for (int i = 0; i < 12; i++) {
      final x =
          70 + (i % 4) * (size.width - 140) / 3;

      final y =
          center.dy - 100 + (i ~/ 4) * 100;

      final trait =
          (i / 12) < dominant;

      canvas.drawCircle(
        Offset(x, y),
        35,
        Paint()
          ..color = trait
              ? colors[i % colors.length]
              : Colors.grey,
      );

      if (showGenes) {
        final text = TextPainter(
          text: TextSpan(
            text: trait ? 'A' : 'a',
            style: const TextStyle(
              color: Colors.white,
              fontSize: 20,
              fontWeight: FontWeight.bold,
            ),
          ),
          textDirection: TextDirection.ltr,
        )..layout();

        text.paint(
          canvas,
          Offset(
            x - text.width / 2,
            y - text.height / 2,
          ),
        );
      }
    }

    final mutationText = TextPainter(
      text: TextSpan(
        text: 'Variation: ${(mutation * 100).round()}%',
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();

    mutationText.paint(
      canvas,
      Offset(
        center.dx - mutationText.width / 2,
        35,
      ),
    );
  }

  @override
  bool shouldRepaint(covariant HeredityPainter oldDelegate) => true;
}