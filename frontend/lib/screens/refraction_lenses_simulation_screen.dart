import 'dart:math' as math;
import 'package:flutter/material.dart';

class RefractionLensesSimulationScreen extends StatefulWidget {
  const RefractionLensesSimulationScreen({super.key});

  @override
  State<RefractionLensesSimulationScreen> createState() =>
      _RefractionLensesSimulationScreenState();
}

class _RefractionLensesSimulationScreenState
    extends State<RefractionLensesSimulationScreen> {
  double angle = 35;
  double refractiveIndex = 1.5;
  bool convexLens = true;

  void reset() {
    setState(() {
      angle = 35;
      refractiveIndex = 1.5;
      convexLens = true;
    });
  }

  @override
  Widget build(BuildContext context) {
    final radians = angle * math.pi / 180;
    final sinR = math.sin(radians) / refractiveIndex;
    final refractionAngle =
        math.asin(sinR.clamp(-1.0, 1.0)) * 180 / math.pi;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Refraction & Lenses Lab'),
        actions: [
          IconButton(
            onPressed: reset,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            Card(
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Text(
                  'Explore how light bends when it enters a new medium '
                  'and how lenses change the direction of light.',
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
                painter: _RefractionPainter(
                  angle: angle,
                  refractiveIndex: refractiveIndex,
                  convex: convexLens,
                ),
                child: const SizedBox.expand(),
              ),
            ),
            const SizedBox(height: 16),
            SegmentedButton<bool>(
              segments: const [
                ButtonSegment(
                  value: true,
                  label: Text('Convex Lens'),
                  icon: Icon(Icons.circle_outlined),
                ),
                ButtonSegment(
                  value: false,
                  label: Text('Concave Lens'),
                  icon: Icon(Icons.blur_on),
                ),
              ],
              selected: {convexLens},
              onSelectionChanged: (value) {
                setState(() => convexLens = value.first);
              },
            ),
            const SizedBox(height: 16),
            _label('Incident Angle', '${angle.toStringAsFixed(0)}°'),
            Slider(
              value: angle,
              min: 5,
              max: 75,
              divisions: 14,
              onChanged: (v) => setState(() => angle = v),
            ),
            _label(
              'Refractive Index',
              refractiveIndex.toStringAsFixed(2),
            ),
            Slider(
              value: refractiveIndex,
              min: 1.1,
              max: 2.4,
              divisions: 13,
              onChanged: (v) => setState(() => refractiveIndex = v),
            ),
            Card(
              child: ListTile(
                title: const Text('Calculated Refraction Angle'),
                trailing: Text(
                  '${refractionAngle.toStringAsFixed(1)}°',
                  style: const TextStyle(
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
              ),
            ),
            const Card(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Text(
                  'Snell’s law: n₁ sin θ₁ = n₂ sin θ₂. '
                  'A convex lens tends to converge parallel rays, while '
                  'a concave lens tends to diverge them.',
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _label(String title, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          title,
          style: const TextStyle(fontWeight: FontWeight.bold),
        ),
        Text(value),
      ],
    );
  }
}

class _RefractionPainter extends CustomPainter {
  final double angle;
  final double refractiveIndex;
  final bool convex;

  _RefractionPainter({
    required this.angle,
    required this.refractiveIndex,
    required this.convex,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()..strokeWidth = 3;

    final midY = size.height / 2;

    paint.color = Colors.blue.withValues(alpha: 0.2);
    canvas.drawRect(
      Rect.fromLTWH(0, midY, size.width, size.height / 2),
      paint,
    );

    paint.color = Colors.grey;
    paint.strokeWidth = 2;

    canvas.drawLine(
      Offset(0, midY),
      Offset(size.width, midY),
      paint,
    );

    final lensPaint = Paint()
      ..color = Colors.cyan.withValues(alpha: 0.45)
      ..style = PaintingStyle.fill;

    final path = Path();

    if (convex) {
      path.moveTo(size.width / 2 - 20, 50);
      path.quadraticBezierTo(
        size.width / 2 - 75,
        midY,
        size.width / 2 - 20,
        size.height - 50,
      );
      path.lineTo(size.width / 2 + 20, size.height - 50);
      path.quadraticBezierTo(
        size.width / 2 + 75,
        midY,
        size.width / 2 + 20,
        50,
      );
    } else {
      path.moveTo(size.width / 2 - 45, 50);
      path.quadraticBezierTo(
        size.width / 2 - 15,
        midY,
        size.width / 2 - 45,
        size.height - 50,
      );
      path.lineTo(size.width / 2 + 45, size.height - 50);
      path.quadraticBezierTo(
        size.width / 2 + 15,
        midY,
        size.width / 2 + 45,
        50,
      );
    }

    path.close();
    canvas.drawPath(path, lensPaint);

    final rayPaint = Paint()
      ..color = Colors.orange
      ..strokeWidth = 4;

    final start = Offset(20, midY - 110);
    final lensX = size.width / 2;

    canvas.drawLine(
      start,
      Offset(lensX, midY),
      rayPaint,
    );

    final radians = angle * math.pi / 180;
    final endX = size.width - 20;
    final endY = midY + math.tan(radians / refractiveIndex) * 100;

    canvas.drawLine(
      Offset(lensX, midY),
      Offset(endX, endY.clamp(20, size.height - 20)),
      rayPaint,
    );

    canvas.drawCircle(
      Offset(lensX, midY),
      6,
      Paint()..color = Colors.red,
    );
  }

  @override
  bool shouldRepaint(covariant _RefractionPainter oldDelegate) => true;
}