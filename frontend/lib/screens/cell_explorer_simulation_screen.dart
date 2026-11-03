import 'package:flutter/material.dart';
import 'dart:math' as math;

class CellExplorerSimulationScreen extends StatefulWidget {
  const CellExplorerSimulationScreen({super.key});

  @override
  State<CellExplorerSimulationScreen> createState() =>
      _CellExplorerSimulationScreenState();
}

class _CellExplorerSimulationScreenState
    extends State<CellExplorerSimulationScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  double membrane = 0.75;
  double nucleusSize = 0.45;
  bool showOrganelles = true;
  bool showLabels = true;
  bool animate = true;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 6),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void reset() {
    setState(() {
      membrane = 0.75;
      nucleusSize = 0.45;
      showOrganelles = true;
      showLabels = true;
      animate = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cell Explorer'),
        backgroundColor: Colors.green,
        foregroundColor: Colors.white,
      ),
      body: Column(
        children: [
          Expanded(
            child: AnimatedBuilder(
              animation: _controller,
              builder: (_, __) {
                return CustomPaint(
                  painter: CellPainter(
                    animation: animate ? _controller.value : 0,
                    membrane: membrane,
                    nucleusSize: nucleusSize,
                    showOrganelles: showOrganelles,
                    showLabels: showLabels,
                  ),
                  child: const SizedBox.expand(),
                );
              },
            ),
          ),
          Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              boxShadow: [
                BoxShadow(
                  blurRadius: 8,
                  color: Colors.black.withAlpha(20),
                ),
              ],
            ),
            child: SingleChildScrollView(
              child: Column(
                children: [
                  _slider(
                    'Cell Membrane',
                    membrane,
                    (v) => setState(() => membrane = v),
                  ),
                  _slider(
                    'Nucleus Size',
                    nucleusSize,
                    (v) => setState(() => nucleusSize = v),
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: SwitchListTile(
                          title: const Text('Organelles'),
                          value: showOrganelles,
                          onChanged: (v) =>
                              setState(() => showOrganelles = v),
                        ),
                      ),
                      Expanded(
                        child: SwitchListTile(
                          title: const Text('Labels'),
                          value: showLabels,
                          onChanged: (v) =>
                              setState(() => showLabels = v),
                        ),
                      ),
                    ],
                  ),
                  Row(
                    children: [
                      Expanded(
                        child: ElevatedButton.icon(
                          onPressed: () => setState(() => animate = !animate),
                          icon: Icon(
                            animate ? Icons.pause : Icons.play_arrow,
                          ),
                          label: Text(animate ? 'Pause' : 'Play'),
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
                    'Explore how the cell membrane, nucleus, mitochondria, '
                    'vacuoles and other organelles are arranged inside a cell.',
                    textAlign: TextAlign.center,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _slider(
    String title,
    double value,
    ValueChanged<double> onChanged,
  ) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          '$title: ${(value * 100).round()}%',
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        Slider(
          value: value,
          min: 0.2,
          max: 1,
          onChanged: onChanged,
        ),
      ],
    );
  }
}

class CellPainter extends CustomPainter {
  final double animation;
  final double membrane;
  final double nucleusSize;
  final bool showOrganelles;
  final bool showLabels;

  CellPainter({
    required this.animation,
    required this.membrane,
    required this.nucleusSize,
    required this.showOrganelles,
    required this.showLabels,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2 - 30);
    final radius =
        math.min(size.width, size.height) * 0.32 * membrane + 35;

    final cellPaint = Paint()
      ..color = Colors.lightGreen.withAlpha(90)
      ..style = PaintingStyle.fill;

    final borderPaint = Paint()
      ..color = Colors.green.shade700
      ..style = PaintingStyle.stroke
      ..strokeWidth = 5;

    canvas.drawCircle(center, radius, cellPaint);
    canvas.drawCircle(center, radius, borderPaint);

    final nucleusRadius = radius * nucleusSize * 0.55;

    canvas.drawCircle(
      center,
      nucleusRadius,
      Paint()..color = Colors.deepPurple.withAlpha(130),
    );

    canvas.drawCircle(
      center,
      nucleusRadius,
      Paint()
        ..color = Colors.deepPurple
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3,
    );

    if (showOrganelles) {
      final organelles = [
        ('Mitochondria', -0.9, 0.45, Colors.orange),
        ('Vacuole', 0.9, -0.4, Colors.blue),
        ('Chloroplast', -0.7, -0.55, Colors.green),
        ('Ribosome', 0.7, 0.55, Colors.red),
      ];

      for (var i = 0; i < organelles.length; i++) {
        final item = organelles[i];

        final dx = center.dx + radius * item.$2;
        final dy = center.dy + radius * item.$3;

        final pulse =
            1 + math.sin((animation * math.pi * 2) + i) * 0.08;

        canvas.drawOval(
          Rect.fromCenter(
            center: Offset(dx, dy),
            width: 40 * pulse,
            height: 25 * pulse,
          ),
          Paint()..color = item.$4.withAlpha(180),
        );

        if (showLabels) {
          final textPainter = TextPainter(
            text: TextSpan(
              text: item.$1,
              style: const TextStyle(
                color: Colors.black87,
                fontSize: 12,
                fontWeight: FontWeight.bold,
              ),
            ),
            textDirection: TextDirection.ltr,
          )..layout();

          textPainter.paint(
            canvas,
            Offset(dx - textPainter.width / 2, dy + 25),
          );
        }
      }
    }

    if (showLabels) {
      final painter = TextPainter(
        text: const TextSpan(
          text: 'NUCLEUS',
          style: TextStyle(
            color: Colors.white,
            fontWeight: FontWeight.bold,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();

      painter.paint(
        canvas,
        Offset(
          center.dx - painter.width / 2,
          center.dy - painter.height / 2,
        ),
      );

      final title = TextPainter(
        text: const TextSpan(
          text: 'CELL',
          style: TextStyle(
            fontSize: 22,
            fontWeight: FontWeight.bold,
            color: Colors.green,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();

      title.paint(
        canvas,
        Offset(size.width / 2 - title.width / 2, 25),
      );
    }
  }

  @override
  bool shouldRepaint(covariant CellPainter oldDelegate) => true;
}