import 'dart:math' as math;
import 'package:flutter/material.dart';

class WorkEnergyPowerSimulationScreen extends StatefulWidget {
  const WorkEnergyPowerSimulationScreen({super.key});

  @override
  State<WorkEnergyPowerSimulationScreen> createState() =>
      _WorkEnergyPowerSimulationScreenState();
}

class _WorkEnergyPowerSimulationScreenState
    extends State<WorkEnergyPowerSimulationScreen>
    with SingleTickerProviderStateMixin {
  late AnimationController _controller;

  double force = 50;
  double distance = 10;
  double time = 5;
  bool running = false;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    );
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void start() {
    setState(() => running = true);
    _controller.forward(from: 0);
  }

  void reset() {
    _controller.stop();
    setState(() {
      force = 50;
      distance = 10;
      time = 5;
      running = false;
    });
  }

  @override
  Widget build(BuildContext context) {
    final work = force * distance;
    final power = work / time;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Work, Energy & Power'),
        actions: [
          IconButton(
            onPressed: reset,
            icon: const Icon(Icons.refresh),
          ),
        ],
      ),
      body: AnimatedBuilder(
        animation: _controller,
        builder: (context, child) {
          return SingleChildScrollView(
            padding: const EdgeInsets.all(16),
            child: Column(
              children: [
                Container(
                  height: 280,
                  decoration: BoxDecoration(
                    color: Theme.of(context)
                        .colorScheme
                        .surfaceContainerHighest,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: CustomPaint(
                    painter: _WorkPainter(
                      progress: _controller.value,
                      force: force,
                    ),
                    child: const SizedBox.expand(),
                  ),
                ),
                const SizedBox(height: 16),
                _slider(
                  'Force',
                  '${force.toStringAsFixed(0)} N',
                  force,
                  10,
                  200,
                  (v) => setState(() => force = v),
                ),
                _slider(
                  'Distance',
                  '${distance.toStringAsFixed(1)} m',
                  distance,
                  1,
                  30,
                  (v) => setState(() => distance = v),
                ),
                _slider(
                  'Time',
                  '${time.toStringAsFixed(1)} s',
                  time,
                  1,
                  20,
                  (v) => setState(() => time = v),
                ),
                Row(
                  children: [
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed: start,
                        icon: const Icon(Icons.play_arrow),
                        label: const Text('Perform Work'),
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                _result('Work Done', '${work.toStringAsFixed(1)} J'),
                _result('Power', '${power.toStringAsFixed(1)} W'),
                const Card(
                  child: Padding(
                    padding: EdgeInsets.all(16),
                    child: Text(
                      'When force and displacement are in the same direction, '
                      'work can be represented as W = F × d. Power describes '
                      'the rate at which work is done: P = W/t.',
                    ),
                  ),
                ),
              ],
            ),
          );
        },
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

class _WorkPainter extends CustomPainter {
  final double progress;
  final double force;

  _WorkPainter({
    required this.progress,
    required this.force,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final groundY = size.height - 55;

    canvas.drawLine(
      Offset(20, groundY),
      Offset(size.width - 20, groundY),
      Paint()
        ..color = Colors.grey
        ..strokeWidth = 4,
    );

    final x = 40 + progress * (size.width - 110);

    canvas.drawRect(
      Rect.fromLTWH(x, groundY - 55, 60, 55),
      Paint()..color = Colors.blue,
    );

    final arrowPaint = Paint()
      ..color = Colors.red
      ..strokeWidth = 6;

    canvas.drawLine(
      Offset(x + 60, groundY - 28),
      Offset(x + 60 + math.min(force, 150), groundY - 28),
      arrowPaint,
    );

    final head = Path()
      ..moveTo(
        x + 60 + math.min(force, 150),
        groundY - 28,
      )
      ..lineTo(
        x + 45 + math.min(force, 150),
        groundY - 40,
      )
      ..lineTo(
        x + 45 + math.min(force, 150),
        groundY - 16,
      )
      ..close();

    canvas.drawPath(head, arrowPaint);
  }

  @override
  bool shouldRepaint(covariant _WorkPainter oldDelegate) => true;
}