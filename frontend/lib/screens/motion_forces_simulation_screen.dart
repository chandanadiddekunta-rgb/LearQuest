import 'dart:math' as math;
import 'package:flutter/material.dart';

class MotionForcesSimulationScreen extends StatefulWidget {
  const MotionForcesSimulationScreen({super.key});

  @override
  State<MotionForcesSimulationScreen> createState() =>
      _MotionForcesSimulationScreenState();
}

class _MotionForcesSimulationScreenState
    extends State<MotionForcesSimulationScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  double _mass = 5.0;
  double _rightForce = 10.0;
  double _leftForce = 0.0;

  double _velocity = 0.0;
  double _distance = 0.0;
  double _time = 0.0;

  bool _running = false;

  DateTime? _lastTick;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 16),
    )..addListener(_tick);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  double get netForce => _rightForce - _leftForce;

  double get acceleration => netForce / _mass;

  void _tick() {
    if (!_running) {
      _lastTick = null;
      return;
    }

    final now = DateTime.now();

    if (_lastTick == null) {
      _lastTick = now;
      return;
    }

    final dt =
        now.difference(_lastTick!).inMicroseconds / 1000000.0;

    _lastTick = now;

    if (dt <= 0 || dt > 0.1) {
      return;
    }

    setState(() {
      _time += dt;

      _velocity += acceleration * dt;

      _distance += _velocity * dt;

      if (_distance < 0) {
        _distance = 0;
        _velocity = 0;
      }
    });
  }

  void _toggleRunning() {
    setState(() {
      _running = !_running;
      _lastTick = null;
    });

    if (_running) {
      _controller.repeat();
    } else {
      _controller.stop();
    }
  }

  void _reset() {
    setState(() {
      _mass = 5.0;
      _rightForce = 10.0;
      _leftForce = 0.0;

      _velocity = 0.0;
      _distance = 0.0;
      _time = 0.0;

      _running = false;
      _lastTick = null;
    });

    _controller.stop();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F7FB),
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF17202A),
        elevation: 0,
        centerTitle: true,
        title: const Text(
          'Motion & Forces Lab',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        actions: [
          IconButton(
            tooltip: 'Reset',
            onPressed: _reset,
            icon: const Icon(Icons.restart_alt_rounded),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final wide = constraints.maxWidth >= 950;

            if (wide) {
              return Row(
                children: [
                  Expanded(
                    flex: 7,
                    child: _buildSimulation(),
                  ),
                  SizedBox(
                    width: 350,
                    child: _buildControls(),
                  ),
                ],
              );
            }

            return SingleChildScrollView(
              child: Column(
                children: [
                  _buildSimulation(),
                  _buildControls(),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildSimulation() {
    return Container(
      margin: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            blurRadius: 20,
            offset: const Offset(0, 8),
            color: Colors.black.withValues(alpha: 0.06),
          ),
        ],
      ),
      child: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(22, 20, 22, 8),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(11),
                  decoration: BoxDecoration(
                    color: Colors.blue.withValues(alpha: 0.10),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: const Icon(
                    Icons.speed_rounded,
                    color: Colors.blue,
                  ),
                ),
                const SizedBox(width: 12),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Explore motion',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 3),
                      Text(
                        'Change forces and mass to see how motion changes.',
                        style: TextStyle(
                          color: Colors.black54,
                          fontSize: 13,
                        ),
                      ),
                    ],
                  ),
                ),
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 8,
                  ),
                  decoration: BoxDecoration(
                    color: Colors.blue.withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    'VIRTUAL LAB',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      color: Colors.blue,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          SizedBox(
            height: 470,
            child: LayoutBuilder(
              builder: (context, constraints) {
                return CustomPaint(
                  painter: _MotionPainter(
                    velocity: _velocity,
                    distance: _distance,
                    rightForce: _rightForce,
                    leftForce: _leftForce,
                    mass: _mass,
                    running: _running,
                  ),
                  child: const SizedBox.expand(),
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
            child: _buildStatusCard(),
          ),
        ],
      ),
    );
  }

  Widget _buildStatusCard() {
    final balanced = netForce.abs() < 0.01;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(
        color: balanced
            ? Colors.green.withValues(alpha: 0.07)
            : Colors.blue.withValues(alpha: 0.07),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: balanced
              ? Colors.green.withValues(alpha: 0.15)
              : Colors.blue.withValues(alpha: 0.15),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(
            balanced
                ? Icons.balance_rounded
                : Icons.directions_run_rounded,
            color: balanced ? Colors.green : Colors.blue,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              balanced
                  ? 'Balanced forces: net force is zero. '
                      'The cart keeps its current velocity.'
                  : 'Unbalanced forces: the cart has a net force of '
                      '${netForce.toStringAsFixed(1)} N and an acceleration '
                      'of ${acceleration.toStringAsFixed(2)} m/s².',
              style: const TextStyle(
                height: 1.5,
                fontWeight: FontWeight.w500,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildControls() {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(0, 16, 16, 16),
      child: Column(
        children: [
          _controlCard(
            title: 'Simulation',
            icon: Icons.play_circle_outline_rounded,
            child: Column(
              children: [
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: _toggleRunning,
                    icon: Icon(
                      _running
                          ? Icons.pause_rounded
                          : Icons.play_arrow_rounded,
                    ),
                    label: Text(
                      _running ? 'Pause Experiment' : 'Start Experiment',
                    ),
                    style: ElevatedButton.styleFrom(
                      backgroundColor: Colors.blue,
                      foregroundColor: Colors.white,
                      padding: const EdgeInsets.symmetric(
                        vertical: 15,
                      ),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 10),
                OutlinedButton.icon(
                  onPressed: _reset,
                  icon: const Icon(Icons.restart_alt_rounded),
                  label: const Text('Reset'),
                  style: OutlinedButton.styleFrom(
                    minimumSize: const Size(
                      double.infinity,
                      48,
                    ),
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          _controlCard(
            title: 'Object',
            icon: Icons.inventory_2_outlined,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Text(
                      'Mass',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const Spacer(),
                    Text(
                      '${_mass.toStringAsFixed(1)} kg',
                      style: const TextStyle(
                        color: Colors.blue,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                Slider(
                  value: _mass,
                  min: 1,
                  max: 20,
                  divisions: 38,
                  label: '${_mass.toStringAsFixed(1)} kg',
                  onChanged: (value) {
                    setState(() {
                      _mass = value;
                    });
                  },
                ),
                const Text(
                  'A larger mass requires more force to produce the same acceleration.',
                  style: TextStyle(
                    color: Colors.black54,
                    fontSize: 13,
                    height: 1.4,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          _controlCard(
            title: 'Forces',
            icon: Icons.compare_arrows_rounded,
            child: Column(
              children: [
                _forceSlider(
                  title: 'Right force',
                  value: _rightForce,
                  color: Colors.green,
                  icon: Icons.arrow_forward_rounded,
                  onChanged: (value) {
                    setState(() {
                      _rightForce = value;
                    });
                  },
                ),
                const SizedBox(height: 15),
                _forceSlider(
                  title: 'Left force',
                  value: _leftForce,
                  color: Colors.red,
                  icon: Icons.arrow_back_rounded,
                  onChanged: (value) {
                    setState(() {
                      _leftForce = value;
                    });
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          _controlCard(
            title: 'Measurements',
            icon: Icons.analytics_outlined,
            child: Column(
              children: [
                _measurementRow(
                  'Net force',
                  '${netForce.toStringAsFixed(1)} N',
                ),
                const SizedBox(height: 9),
                _measurementRow(
                  'Acceleration',
                  '${acceleration.toStringAsFixed(2)} m/s²',
                ),
                const SizedBox(height: 9),
                _measurementRow(
                  'Velocity',
                  '${_velocity.toStringAsFixed(2)} m/s',
                ),
                const SizedBox(height: 9),
                _measurementRow(
                  'Distance',
                  '${_distance.toStringAsFixed(2)} m',
                ),
                const SizedBox(height: 9),
                _measurementRow(
                  'Time',
                  '${_time.toStringAsFixed(2)} s',
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          _buildNewtonCard(),
        ],
      ),
    );
  }

  Widget _forceSlider({
    required String title,
    required double value,
    required Color color,
    required IconData icon,
    required ValueChanged<double> onChanged,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(
              icon,
              color: color,
              size: 20,
            ),
            const SizedBox(width: 7),
            Text(
              title,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
              ),
            ),
            const Spacer(),
            Text(
              '${value.toStringAsFixed(1)} N',
              style: TextStyle(
                color: color,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
        Slider(
          value: value,
          min: 0,
          max: 30,
          divisions: 30,
          activeColor: color,
          label: '${value.toStringAsFixed(0)} N',
          onChanged: onChanged,
        ),
      ],
    );
  }

  Widget _measurementRow(
    String title,
    String value,
  ) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 13,
        vertical: 12,
      ),
      decoration: BoxDecoration(
        color: Colors.grey.withValues(alpha: 0.06),
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
          Text(
            value,
            style: const TextStyle(
              color: Colors.blue,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  Widget _controlCard({
    required String title,
    required IconData icon,
    required Widget child,
  }) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            blurRadius: 16,
            offset: const Offset(0, 6),
            color: Colors.black.withValues(alpha: 0.05),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                icon,
                size: 20,
                color: Colors.blue,
              ),
              const SizedBox(width: 8),
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ],
          ),
          const SizedBox(height: 15),
          child,
        ],
      ),
    );
  }

  Widget _buildNewtonCard() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Colors.blue.withValues(alpha: 0.08),
            Colors.indigo.withValues(alpha: 0.04),
          ],
        ),
        borderRadius: BorderRadius.circular(22),
      ),
      child: const Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(
                Icons.lightbulb_outline_rounded,
                color: Colors.blue,
              ),
              SizedBox(width: 8),
              Text(
                'Newton\'s second law',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ],
          ),
          SizedBox(height: 12),
          Text(
            'F = m × a',
            style: TextStyle(
              fontSize: 24,
              fontWeight: FontWeight.bold,
            ),
          ),
          SizedBox(height: 8),
          Text(
            'Acceleration increases when the net force increases. '
            'For the same force, increasing the mass decreases the acceleration.',
            style: TextStyle(
              height: 1.5,
              color: Colors.black54,
            ),
          ),
        ],
      ),
    );
  }
}

class _MotionPainter extends CustomPainter {
  final double velocity;
  final double distance;
  final double rightForce;
  final double leftForce;
  final double mass;
  final bool running;

  _MotionPainter({
    required this.velocity,
    required this.distance,
    required this.rightForce,
    required this.leftForce,
    required this.mass,
    required this.running,
  });

  @override
  void paint(Canvas canvas, Size size) {
    _drawBackground(canvas, size);
    _drawGround(canvas, size);

    final trackLeft = size.width * 0.08;
    final trackRight = size.width * 0.92;
    final trackWidth = trackRight - trackLeft;

    final cartX = trackLeft +
        (distance % 100) / 100 * trackWidth;

    final cartCenter = Offset(
      cartX,
      size.height * 0.57,
    );

    _drawDistanceMarkers(
      canvas,
      size,
      trackLeft,
      trackRight,
    );

    _drawForceArrow(
      canvas,
      cartCenter,
      rightForce,
      true,
    );

    _drawForceArrow(
      canvas,
      cartCenter,
      leftForce,
      false,
    );

    _drawCart(
      canvas,
      cartCenter,
    );

    _drawVelocityArrow(
      canvas,
      cartCenter,
      velocity,
    );

    _drawInformation(
      canvas,
      size,
    );

    if (running) {
      _drawRunningIndicator(
        canvas,
        cartCenter,
      );
    }
  }

  void _drawBackground(
    Canvas canvas,
    Size size,
  ) {
    final paint = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topCenter,
        end: Alignment.bottomCenter,
        colors: [
          Color(0xFFF8FBFF),
          Color(0xFFEAF2FF),
        ],
      ).createShader(
        Rect.fromLTWH(
          0,
          0,
          size.width,
          size.height,
        ),
      );

    canvas.drawRect(
      Rect.fromLTWH(
        0,
        0,
        size.width,
        size.height,
      ),
      paint,
    );

    final gridPaint = Paint()
      ..color = Colors.blueGrey.withValues(alpha: 0.045)
      ..strokeWidth = 1;

    for (double x = 0; x < size.width; x += 35) {
      canvas.drawLine(
        Offset(x, 0),
        Offset(x, size.height),
        gridPaint,
      );
    }

    for (double y = 0; y < size.height; y += 35) {
      canvas.drawLine(
        Offset(0, y),
        Offset(size.width, y),
        gridPaint,
      );
    }
  }

  void _drawGround(
    Canvas canvas,
    Size size,
  ) {
    final y = size.height * 0.65;

    final linePaint = Paint()
      ..color = Colors.blueGrey.shade400
      ..strokeWidth = 3;

    canvas.drawLine(
      Offset(size.width * 0.08, y),
      Offset(size.width * 0.92, y),
      linePaint,
    );

    final dashPaint = Paint()
      ..color = Colors.blueGrey.withValues(alpha: 0.35)
      ..strokeWidth = 1;

    for (
      double x = size.width * 0.08;
      x < size.width * 0.92;
      x += 28
    ) {
      canvas.drawLine(
        Offset(x, y + 5),
        Offset(x + 14, y + 5),
        dashPaint,
      );
    }
  }

  void _drawDistanceMarkers(
    Canvas canvas,
    Size size,
    double left,
    double right,
  ) {
    final y = size.height * 0.65;

    final paint = Paint()
      ..color = Colors.blueGrey.withValues(alpha: 0.55)
      ..strokeWidth = 1;

    const count = 10;

    for (int i = 0; i <= count; i++) {
      final x =
          left + (right - left) * i / count;

      canvas.drawLine(
        Offset(x, y - 8),
        Offset(x, y + 8),
        paint,
      );

      _text(
        canvas,
        '${i * 10} m',
        Offset(
          x - 13,
          y + 15,
        ),
        Colors.blueGrey.shade600,
        10,
      );
    }
  }

  void _drawCart(
    Canvas canvas,
    Offset center,
  ) {
    final bodyRect = Rect.fromCenter(
      center: center.translate(0, -30),
      width: 105,
      height: 58,
    );

    final bodyPaint = Paint()
      ..shader = const LinearGradient(
        colors: [
          Color(0xFF60A5FA),
          Color(0xFF2563EB),
        ],
      ).createShader(bodyRect);

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        bodyRect,
        const Radius.circular(12),
      ),
      bodyPaint,
    );

    final topPaint = Paint()
      ..color = Colors.white.withValues(alpha: 0.85);

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromCenter(
          center: center.translate(0, -39),
          width: 55,
          height: 25,
        ),
        const Radius.circular(7),
      ),
      topPaint,
    );

    final wheelPaint = Paint()
      ..color = Colors.blueGrey.shade800;

    canvas.drawCircle(
      center.translate(-32, 4),
      13,
      wheelPaint,
    );

    canvas.drawCircle(
      center.translate(32, 4),
      13,
      wheelPaint,
    );

    final hubPaint = Paint()
      ..color = Colors.white;

    canvas.drawCircle(
      center.translate(-32, 4),
      5,
      hubPaint,
    );

    canvas.drawCircle(
      center.translate(32, 4),
      5,
      hubPaint,
    );

    _text(
      canvas,
      '${mass.toStringAsFixed(1)} kg',
      center.translate(-22, -78),
      Colors.blue.shade800,
      12,
    );
  }

  void _drawForceArrow(
    Canvas canvas,
    Offset cartCenter,
    double force,
    bool right,
  ) {
    if (force <= 0) {
      return;
    }

    final maxLength = 115.0;
    final length =
        maxLength * (force / 30).clamp(0.0, 1.0);

    final y = cartCenter.dy - 30;

    final start = right
        ? cartCenter.translate(55, -30)
        : cartCenter.translate(-55, -30);

    final end = right
        ? start.translate(length, 0)
        : start.translate(-length, 0);

    final color = right
        ? Colors.green
        : Colors.red;

    final paint = Paint()
      ..color = color
      ..strokeWidth = 5
      ..strokeCap = StrokeCap.round;

    canvas.drawLine(
      start,
      end,
      paint,
    );

    final direction = right
        ? const Offset(1, 0)
        : const Offset(-1, 0);

    final arrowBase = end - direction * 14;

    final path = Path()
      ..moveTo(end.dx, end.dy)
      ..lineTo(
        arrowBase.dx,
        arrowBase.dy - 8,
      )
      ..lineTo(
        arrowBase.dx,
        arrowBase.dy + 8,
      )
      ..close();

    canvas.drawPath(
      path,
      Paint()..color = color,
    );

    final labelX = right
        ? start.dx + length / 2 - 18
        : start.dx - length / 2 - 18;

    _text(
      canvas,
      '${force.toStringAsFixed(0)} N',
      Offset(labelX, y - 18),
      color,
      12,
    );
  }

  void _drawVelocityArrow(
    Canvas canvas,
    Offset cartCenter,
    double velocity,
  ) {
    if (velocity.abs() < 0.05) {
      return;
    }

    final right = velocity > 0;

    final length =
        (velocity.abs() * 12).clamp(25.0, 130.0);

    final start = cartCenter.translate(
      0,
      58,
    );

    final end = right
        ? start.translate(length, 0)
        : start.translate(-length, 0);

    final paint = Paint()
      ..color = Colors.deepPurple
      ..strokeWidth = 4
      ..strokeCap = StrokeCap.round;

    canvas.drawLine(
      start,
      end,
      paint,
    );

    final direction = right
        ? const Offset(1, 0)
        : const Offset(-1, 0);

    final base = end - direction * 12;

    final path = Path()
      ..moveTo(end.dx, end.dy)
      ..lineTo(
        base.dx,
        base.dy - 7,
      )
      ..lineTo(
        base.dx,
        base.dy + 7,
      )
      ..close();

    canvas.drawPath(
      path,
      Paint()..color = Colors.deepPurple,
    );

    _text(
      canvas,
      'v = ${velocity.toStringAsFixed(2)} m/s',
      Offset(
        (start.dx + end.dx) / 2 - 35,
        start.dy + 10,
      ),
      Colors.deepPurple,
      11,
    );
  }

  void _drawInformation(
    Canvas canvas,
    Size size,
  ) {
    final rect = Rect.fromLTWH(
      size.width * 0.07,
      24,
      size.width * 0.86,
      76,
    );

    final paint = Paint()
      ..color = Colors.white.withValues(alpha: 0.88);

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        rect,
        const Radius.circular(18),
      ),
      paint,
    );

    _text(
      canvas,
      'NET FORCE',
      Offset(
        rect.left + 16,
        rect.top + 14,
      ),
      Colors.blueGrey.shade600,
      10,
    );

    _text(
      canvas,
      '${(rightForce - leftForce).toStringAsFixed(1)} N',
      Offset(
        rect.left + 16,
        rect.top + 34,
      ),
      Colors.blue.shade700,
      17,
    );

    _text(
      canvas,
      'ACCELERATION',
      Offset(
        rect.left + 150,
        rect.top + 14,
      ),
      Colors.blueGrey.shade600,
      10,
    );

    _text(
      canvas,
      '${((rightForce - leftForce) / mass).toStringAsFixed(2)} m/s²',
      Offset(
        rect.left + 150,
        rect.top + 34,
      ),
      Colors.blue.shade700,
      17,
    );

    _text(
      canvas,
      'TIME',
      Offset(
        rect.right - 115,
        rect.top + 14,
      ),
      Colors.blueGrey.shade600,
      10,
    );

    _text(
      canvas,
      running ? 'RUNNING' : 'PAUSED',
      Offset(
        rect.right - 115,
        rect.top + 34,
      ),
      running ? Colors.green : Colors.orange,
      14,
    );
  }

  void _drawRunningIndicator(
    Canvas canvas,
    Offset center,
  ) {
    final paint = Paint()
      ..color = Colors.green.withValues(alpha: 0.12);

    canvas.drawCircle(
      center.translate(0, -95),
      8,
      paint,
    );

    canvas.drawCircle(
      center.translate(0, -95),
      4,
      Paint()..color = Colors.green,
    );
  }

  void _text(
    Canvas canvas,
    String text,
    Offset position,
    Color color,
    double size,
  ) {
    final painter = TextPainter(
      text: TextSpan(
        text: text,
        style: TextStyle(
          color: color,
          fontSize: size,
          fontWeight: FontWeight.bold,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();

    painter.paint(
      canvas,
      position,
    );
  }

  @override
  bool shouldRepaint(
    covariant _MotionPainter oldDelegate,
  ) {
    return oldDelegate.velocity != velocity ||
        oldDelegate.distance != distance ||
        oldDelegate.rightForce != rightForce ||
        oldDelegate.leftForce != leftForce ||
        oldDelegate.mass != mass ||
        oldDelegate.running != running;
  }
}