import 'dart:math' as math;
import 'package:flutter/material.dart';

class PressureBuoyancySimulationScreen extends StatefulWidget {
  const PressureBuoyancySimulationScreen({super.key});

  @override
  State<PressureBuoyancySimulationScreen> createState() =>
      _PressureBuoyancySimulationScreenState();
}

class _PressureBuoyancySimulationScreenState
    extends State<PressureBuoyancySimulationScreen> {
  double depth = 2;
  double density = 1000;
  double volume = 0.01;
  double objectDensity = 700;

  void reset() {
    setState(() {
      depth = 2;
      density = 1000;
      volume = 0.01;
      objectDensity = 700;
    });
  }

  @override
  Widget build(BuildContext context) {
    const g = 9.8;

    final pressure = density * g * depth;
    final buoyantForce = density * g * volume;
    final objectMass = objectDensity * volume;
    final weight = objectMass * g;
    final floating = objectDensity < density;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Pressure & Buoyancy Lab'),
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
                  'Change the liquid density, depth and object density '
                  'to explore pressure and buoyancy.',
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
                painter: _BuoyancyPainter(
                  depth: depth,
                  floating: floating,
                ),
                child: const SizedBox.expand(),
              ),
            ),
            const SizedBox(height: 16),
            _slider(
              'Depth',
              '${depth.toStringAsFixed(1)} m',
              depth,
              0.5,
              10,
              (v) => setState(() => depth = v),
            ),
            _slider(
              'Liquid Density',
              '${density.toStringAsFixed(0)} kg/m³',
              density,
              500,
              1500,
              (v) => setState(() => density = v),
            ),
            _slider(
              'Object Volume',
              '${volume.toStringAsFixed(3)} m³',
              volume,
              0.001,
              0.05,
              (v) => setState(() => volume = v),
            ),
            _slider(
              'Object Density',
              '${objectDensity.toStringAsFixed(0)} kg/m³',
              objectDensity,
              200,
              1800,
              (v) => setState(() => objectDensity = v),
            ),
            _result(
              'Liquid Pressure',
              '${pressure.toStringAsFixed(0)} Pa',
            ),
            _result(
              'Buoyant Force',
              '${buoyantForce.toStringAsFixed(2)} N',
            ),
            _result(
              'Object Weight',
              '${weight.toStringAsFixed(2)} N',
            ),
            Card(
              child: ListTile(
                leading: Icon(
                  floating ? Icons.water : Icons.arrow_downward,
                ),
                title: Text(
                  floating ? 'Object Floats' : 'Object Sinks',
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                subtitle: Text(
                  floating
                      ? 'Object density is lower than liquid density.'
                      : 'Object density is greater than or equal to liquid density.',
                ),
              ),
            ),
            const Card(
              child: Padding(
                padding: EdgeInsets.all(16),
                child: Text(
                  'Fluid pressure increases with depth. Buoyant force is '
                  'related to the weight of displaced fluid. An object tends '
                  'to float when its average density is less than that of '
                  'the surrounding fluid.',
                ),
              ),
            ),
          ],
        ),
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
            fontSize: 18,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}

class _BuoyancyPainter extends CustomPainter {
  final double depth;
  final bool floating;

  _BuoyancyPainter({
    required this.depth,
    required this.floating,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final waterTop = 55.0;

    canvas.drawRect(
      Rect.fromLTWH(
        0,
        waterTop,
        size.width,
        size.height - waterTop,
      ),
      Paint()..color = Colors.blue.withValues(alpha: 0.25),
    );

    final objectY = floating
        ? waterTop + 50
        : waterTop + 70 + depth * 18;

    final objectCenter = Offset(
      size.width / 2,
      objectY,
    );

    canvas.drawRect(
      Rect.fromCenter(
        center: objectCenter,
        width: 80,
        height: 65,
      ),
      Paint()..color = Colors.orange,
    );

    final arrowPaint = Paint()
      ..color = Colors.green
      ..strokeWidth = 5;

    canvas.drawLine(
      Offset(objectCenter.dx, objectCenter.dy + 35),
      Offset(objectCenter.dx, objectCenter.dy + 80),
      Paint()
        ..color = Colors.red
        ..strokeWidth = 5,
    );

    canvas.drawLine(
      Offset(objectCenter.dx, objectCenter.dy + 30),
      Offset(objectCenter.dx, objectCenter.dy - 45),
      arrowPaint,
    );

    final textPainter = TextPainter(
      text: TextSpan(
        text: 'Depth: ${depth.toStringAsFixed(1)} m',
        style: const TextStyle(
          fontSize: 17,
          fontWeight: FontWeight.bold,
        ),
      ),
      textDirection: TextDirection.ltr,
    );

    textPainter.layout();
    textPainter.paint(canvas, const Offset(15, 15));

    for (int i = 0; i < 12; i++) {
      final x = 20 + (i * 43) % (size.width - 40);
      final y = waterTop + 20 + (i * 47) % 220;

      canvas.drawCircle(
        Offset(x.toDouble(), y.toDouble()),
        3,
        Paint()..color = Colors.white.withValues(alpha: 0.7),
      );
    }
  }

  @override
  bool shouldRepaint(covariant _BuoyancyPainter oldDelegate) => true;
}