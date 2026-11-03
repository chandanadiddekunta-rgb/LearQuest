import 'package:flutter/material.dart';

class HumanEyeSimulationScreen extends StatefulWidget {
  const HumanEyeSimulationScreen({super.key});

  @override
  State<HumanEyeSimulationScreen> createState() =>
      _HumanEyeSimulationScreenState();
}

class _HumanEyeSimulationScreenState
    extends State<HumanEyeSimulationScreen> {
  double objectDistance = 60;
  double lensPower = 1.0;
  String condition = 'Normal Eye';

  void reset() {
    setState(() {
      objectDistance = 60;
      lensPower = 1.0;
      condition = 'Normal Eye';
    });
  }

  @override
  Widget build(BuildContext context) {
    final focusQuality = (100 -
            (objectDistance - 60).abs() * 0.8 -
            (lensPower - 1).abs() * 25)
        .clamp(0, 100);

    return Scaffold(
      appBar: AppBar(
        title: const Text('Human Eye Explorer'),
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
            const Card(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Text(
                  'Adjust the object distance and eye lens power to explore '
                  'how an image is focused on the retina.',
                ),
              ),
            ),
            const SizedBox(height: 16),
            Container(
              height: 300,
              decoration: BoxDecoration(
                color: Theme.of(context)
                    .colorScheme
                    .surfaceContainerHighest,
                borderRadius: BorderRadius.circular(20),
              ),
              child: CustomPaint(
                painter: _EyePainter(
                  objectDistance: objectDistance,
                  lensPower: lensPower,
                ),
                child: const SizedBox.expand(),
              ),
            ),
            const SizedBox(height: 16),
            DropdownButtonFormField<String>(
              initialValue: condition,
              decoration: const InputDecoration(
                labelText: 'Vision Condition',
                border: OutlineInputBorder(),
              ),
              items: const [
                DropdownMenuItem(
                  value: 'Normal Eye',
                  child: Text('Normal Eye'),
                ),
                DropdownMenuItem(
                  value: 'Myopia',
                  child: Text('Myopia'),
                ),
                DropdownMenuItem(
                  value: 'Hypermetropia',
                  child: Text('Hypermetropia'),
                ),
              ],
              onChanged: (value) {
                if (value != null) {
                  setState(() => condition = value);
                }
              },
            ),
            const SizedBox(height: 16),
            _control(
              'Object Distance',
              '${objectDistance.toStringAsFixed(0)} cm',
              objectDistance,
              20,
              120,
              (v) => setState(() => objectDistance = v),
            ),
            _control(
              'Lens Power',
              '${lensPower.toStringAsFixed(2)}×',
              lensPower,
              0.5,
              1.5,
              (v) => setState(() => lensPower = v),
            ),
            Card(
              child: ListTile(
                title: const Text('Focus Quality'),
                subtitle: Text(condition),
                trailing: Text(
                  '${focusQuality.toStringAsFixed(0)}%',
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
                  'The cornea and eye lens focus light onto the retina. '
                  'Myopia is commonly corrected using a concave lens, '
                  'while hypermetropia is commonly corrected using a '
                  'convex lens.',
                ),
              ),
            ),
          ],
        ),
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

class _EyePainter extends CustomPainter {
  final double objectDistance;
  final double lensPower;

  _EyePainter({
    required this.objectDistance,
    required this.lensPower,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);

    final eyePaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;

    final outline = Paint()
      ..color = Colors.blue
      ..style = PaintingStyle.stroke
      ..strokeWidth = 4;

    final eyeRect = Rect.fromCenter(
      center: center,
      width: size.width * 0.7,
      height: size.height * 0.55,
    );

    canvas.drawOval(eyeRect, eyePaint);
    canvas.drawOval(eyeRect, outline);

    final retinaX = eyeRect.right - 18;

    final retinaPaint = Paint()
      ..color = Colors.red
      ..strokeWidth = 8;

    canvas.drawLine(
      Offset(retinaX, eyeRect.top + 30),
      Offset(retinaX, eyeRect.bottom - 30),
      retinaPaint,
    );

    final lensPaint = Paint()
      ..color = Colors.cyan.withValues(alpha: 0.65)
      ..style = PaintingStyle.fill;

    canvas.drawOval(
      Rect.fromCenter(
        center: Offset(eyeRect.left + 75, center.dy),
        width: 40,
        height: 120,
      ),
      lensPaint,
    );

    final rayPaint = Paint()
      ..color = Colors.orange
      ..strokeWidth = 4;

    final double objectX =
    (eyeRect.left - objectDistance * 2)
        .clamp(20.0, eyeRect.left - 30.0)
        .toDouble();
    canvas.drawLine(
      Offset(objectX, center.dy - 55),
      Offset(eyeRect.left + 75, center.dy),
      rayPaint,
    );

    canvas.drawLine(
      Offset(objectX, center.dy + 55),
      Offset(eyeRect.left + 75, center.dy),
      rayPaint,
    );

    canvas.drawLine(
      Offset(eyeRect.left + 75, center.dy),
      Offset(retinaX, center.dy),
      rayPaint,
    );

    canvas.drawCircle(
      Offset(retinaX, center.dy),
      7,
      Paint()..color = Colors.green,
    );
  }

  @override
  bool shouldRepaint(covariant _EyePainter oldDelegate) => true;
}