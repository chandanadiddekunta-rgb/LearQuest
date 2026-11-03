import 'dart:math' as math;
import 'package:flutter/material.dart';

class LightReflectionSimulationScreen extends StatefulWidget {
  const LightReflectionSimulationScreen({super.key});

  @override
  State<LightReflectionSimulationScreen> createState() =>
      _LightReflectionSimulationScreenState();
}

class _LightReflectionSimulationScreenState
    extends State<LightReflectionSimulationScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _animationController;

  double _mirrorAngle = 0;
  double _sourceX = 0.28;
  double _sourceY = 0.52;

  bool _showNormal = true;
  bool _showAngles = true;
  bool _showLabels = true;
  bool _showParticles = true;

  @override
  void initState() {
    super.initState();

    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    )..repeat();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _reset() {
    setState(() {
      _mirrorAngle = 0;
      _sourceX = 0.28;
      _sourceY = 0.52;

      _showNormal = true;
      _showAngles = true;
      _showLabels = true;
      _showParticles = true;
    });
  }

  double get incidenceAngle {
    final source = Offset(_sourceX, _sourceY);

    const mirrorX = 0.58;
    const mirrorY = 0.50;

    final dx = mirrorX - source.dx;
    final dy = mirrorY - source.dy;

    final rayAngle = math.atan2(dy, dx);

    final normalAngle =
        -math.pi / 2 + (_mirrorAngle * math.pi / 180);

    var difference = (rayAngle - normalAngle).abs();

    while (difference > math.pi) {
      difference -= math.pi;
    }

    if (difference > math.pi / 2) {
      difference = math.pi - difference;
    }

    return difference * 180 / math.pi;
  }

  String get angleDescription {
    final angle = incidenceAngle;

    if (angle < 5) {
      return 'The ray is almost perpendicular to the mirror.';
    }

    if (angle < 30) {
      return 'The ray strikes the mirror at a small angle.';
    }

    if (angle < 60) {
      return 'The ray strikes the mirror at a medium angle.';
    }

    return 'The ray strikes the mirror at a large angle.';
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
          'Light & Reflection Lab',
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
                    color: Colors.amber.withValues(alpha: 0.14),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: const Icon(
                    Icons.wb_sunny_rounded,
                    color: Colors.orange,
                  ),
                ),
                const SizedBox(width: 12),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Explore reflection',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 3),
                      Text(
                        'Move the light source and rotate the mirror.',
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
                    color: Colors.orange.withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    'VIRTUAL LAB',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      color: Colors.orange,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 8),
          SizedBox(
            height: 520,
            child: AnimatedBuilder(
              animation: _animationController,
              builder: (context, child) {
                return LayoutBuilder(
                  builder: (context, constraints) {
                    return GestureDetector(
                      onPanUpdate: (details) {
                        final x =
                            details.localPosition.dx / constraints.maxWidth;

                        final y =
                            details.localPosition.dy / constraints.maxHeight;

                        setState(() {
                          _sourceX = x.clamp(0.10, 0.48);
                          _sourceY = y.clamp(0.20, 0.80);
                        });
                      },
                      child: CustomPaint(
                        painter: _ReflectionPainter(
                          sourcePosition: Offset(
                            _sourceX,
                            _sourceY,
                          ),
                          mirrorAngle: _mirrorAngle,
                          showNormal: _showNormal,
                          showAngles: _showAngles,
                          showLabels: _showLabels,
                          showParticles: _showParticles,
                          animationValue: _animationController.value,
                        ),
                        child: const SizedBox.expand(),
                      ),
                    );
                  },
                );
              },
            ),
          ),
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
            child: _buildLearningMessage(),
          ),
        ],
      ),
    );
  }

  Widget _buildLearningMessage() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(17),
      decoration: BoxDecoration(
        color: Colors.orange.withValues(alpha: 0.07),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: Colors.orange.withValues(alpha: 0.15),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(
            Icons.school_rounded,
            color: Colors.orange,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              'Angle of incidence = ${incidenceAngle.toStringAsFixed(1)}°\n'
              'Angle of reflection = ${incidenceAngle.toStringAsFixed(1)}°\n'
              '$angleDescription',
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
            title: 'Mirror',
            icon: Icons.crop_16_9_rounded,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Row(
                  children: [
                    const Text(
                      'Mirror angle',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const Spacer(),
                    Text(
                      '${_mirrorAngle.toStringAsFixed(0)}°',
                      style: const TextStyle(
                        color: Colors.orange,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                Slider(
                  value: _mirrorAngle,
                  min: -45,
                  max: 45,
                  divisions: 18,
                  label: '${_mirrorAngle.toStringAsFixed(0)}°',
                  onChanged: (value) {
                    setState(() {
                      _mirrorAngle = value;
                    });
                  },
                ),
                const SizedBox(height: 5),
                const Text(
                  'Rotate the mirror to change the direction of the reflected ray.',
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
            title: 'Light source',
            icon: Icons.flashlight_on_rounded,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const Text(
                  'Drag the light source inside the laboratory.',
                  style: TextStyle(
                    color: Colors.black54,
                    height: 1.4,
                  ),
                ),
                const SizedBox(height: 12),
                Container(
                  padding: const EdgeInsets.all(13),
                  decoration: BoxDecoration(
                    color: Colors.amber.withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: const Row(
                    children: [
                      Icon(
                        Icons.touch_app_rounded,
                        color: Colors.orange,
                      ),
                      SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          'Drag anywhere on the lab canvas to move the source.',
                          style: TextStyle(
                            fontSize: 13,
                            height: 1.4,
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          _controlCard(
            title: 'Measurements',
            icon: Icons.architecture_rounded,
            child: Column(
              children: [
                _measurementRow(
                  'Angle of incidence',
                  '${incidenceAngle.toStringAsFixed(1)}°',
                ),
                const SizedBox(height: 10),
                _measurementRow(
                  'Angle of reflection',
                  '${incidenceAngle.toStringAsFixed(1)}°',
                ),
                const SizedBox(height: 10),
                _measurementRow(
                  'Difference',
                  '0.0°',
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          _controlCard(
            title: 'Display',
            icon: Icons.visibility_rounded,
            child: Column(
              children: [
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Normal line'),
                  value: _showNormal,
                  onChanged: (value) {
                    setState(() {
                      _showNormal = value;
                    });
                  },
                ),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Angle measurements'),
                  value: _showAngles,
                  onChanged: (value) {
                    setState(() {
                      _showAngles = value;
                    });
                  },
                ),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Labels'),
                  value: _showLabels,
                  onChanged: (value) {
                    setState(() {
                      _showLabels = value;
                    });
                  },
                ),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Light particles'),
                  value: _showParticles,
                  onChanged: (value) {
                    setState(() {
                      _showParticles = value;
                    });
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          _buildLearningCard(),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: _reset,
              icon: const Icon(Icons.restart_alt_rounded),
              label: const Text('Reset Experiment'),
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 15),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
            ),
          ),
        ],
      ),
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
              color: Colors.orange,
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
                color: Colors.orange,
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

  Widget _buildLearningCard() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Colors.orange.withValues(alpha: 0.08),
            Colors.amber.withValues(alpha: 0.04),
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
                color: Colors.orange,
              ),
              SizedBox(width: 8),
              Text(
                'Law of reflection',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ],
          ),
          SizedBox(height: 12),
          Text(
            '• The incident ray, reflected ray and normal lie in the same plane.',
            style: TextStyle(height: 1.45),
          ),
          SizedBox(height: 6),
          Text(
            '• The angle of incidence is equal to the angle of reflection.',
            style: TextStyle(height: 1.45),
          ),
          SizedBox(height: 6),
          Text(
            '• Angles are measured from the normal, not from the mirror surface.',
            style: TextStyle(height: 1.45),
          ),
        ],
      ),
    );
  }
}

class _ReflectionPainter extends CustomPainter {
  final Offset sourcePosition;
  final double mirrorAngle;
  final bool showNormal;
  final bool showAngles;
  final bool showLabels;
  final bool showParticles;
  final double animationValue;

  _ReflectionPainter({
    required this.sourcePosition,
    required this.mirrorAngle,
    required this.showNormal,
    required this.showAngles,
    required this.showLabels,
    required this.showParticles,
    required this.animationValue,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final bgPaint = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          Color(0xFFFFFCF4),
          Color(0xFFF4F7FC),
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
      bgPaint,
    );

    final source = Offset(
      sourcePosition.dx * size.width,
      sourcePosition.dy * size.height,
    );

    final mirrorCenter = Offset(
      size.width * 0.60,
      size.height * 0.52,
    );

    final double mirrorLength = math.min(
  size.width * 0.46,
  260.0,
).toDouble();

    final angle = mirrorAngle * math.pi / 180;

    final direction = Offset(
      math.cos(angle),
      math.sin(angle),
    );

    final mirrorStart = mirrorCenter - direction * mirrorLength / 2;
    final mirrorEnd = mirrorCenter + direction * mirrorLength / 2;

    final incomingDirection = _normalized(
      mirrorCenter - source,
    );

    final normal = Offset(
      -math.sin(angle),
      math.cos(angle),
    );

    final reflectedDirection =
        incomingDirection -
        normal * (2 * _dot(incomingDirection, normal));

    final rayHit = _calculateRayHit(
      source,
      mirrorStart,
      mirrorEnd,
    );

    final hitPoint = rayHit ?? mirrorCenter;

    final incidentRayEnd = hitPoint;

    final reflectedRayEnd =
        hitPoint + reflectedDirection * size.width * 0.42;

    _drawGrid(
      canvas,
      size,
    );

    _drawMirror(
      canvas,
      mirrorStart,
      mirrorEnd,
    );

    if (showNormal) {
      _drawNormal(
        canvas,
        hitPoint,
        normal,
        size,
      );
    }

    _drawRay(
      canvas,
      source,
      incidentRayEnd,
      const Color(0xFFFFA000),
      4,
    );

    _drawRay(
      canvas,
      hitPoint,
      reflectedRayEnd,
      const Color(0xFFFF6D00),
      4,
    );

    if (showParticles) {
      _drawParticles(
        canvas,
        source,
        hitPoint,
        reflectedRayEnd,
      );
    }

    if (showAngles) {
      _drawAngleArcs(
        canvas,
        source,
        hitPoint,
        reflectedDirection,
        normal,
      );
    }

    _drawSource(
      canvas,
      source,
    );

    if (showLabels) {
      _drawLabels(
        canvas,
        source,
        hitPoint,
        reflectedRayEnd,
        mirrorCenter,
      );
    }
  }

  Offset? _calculateRayHit(
    Offset source,
    Offset mirrorStart,
    Offset mirrorEnd,
  ) {
    final rayDirection = _normalized(
      mirrorEnd - source,
    );

    final segmentDirection = mirrorEnd - mirrorStart;

    final denominator = _cross(
      rayDirection,
      segmentDirection,
    );

    if (denominator.abs() < 0.0001) {
      return null;
    }

    final difference = mirrorStart - source;

    final t = _cross(
      difference,
      segmentDirection,
    ) /
        denominator;

    final u = _cross(
      difference,
      rayDirection,
    ) /
        denominator;

    if (t >= 0 && u >= 0 && u <= 1) {
      return source + rayDirection * t;
    }

    return null;
  }

  double _cross(
    Offset a,
    Offset b,
  ) {
    return a.dx * b.dy - a.dy * b.dx;
  }

  double _dot(
    Offset a,
    Offset b,
  ) {
    return a.dx * b.dx + a.dy * b.dy;
  }

  Offset _normalized(
    Offset value,
  ) {
    final length = math.sqrt(
      value.dx * value.dx +
          value.dy * value.dy,
    );

    if (length == 0) {
      return const Offset(1, 0);
    }

    return Offset(
      value.dx / length,
      value.dy / length,
    );
  }

  void _drawGrid(
    Canvas canvas,
    Size size,
  ) {
    final paint = Paint()
      ..color = Colors.blueGrey.withValues(alpha: 0.05)
      ..strokeWidth = 1;

    const spacing = 35.0;

    for (double x = 0; x < size.width; x += spacing) {
      canvas.drawLine(
        Offset(x, 0),
        Offset(x, size.height),
        paint,
      );
    }

    for (double y = 0; y < size.height; y += spacing) {
      canvas.drawLine(
        Offset(0, y),
        Offset(size.width, y),
        paint,
      );
    }
  }

  void _drawMirror(
    Canvas canvas,
    Offset start,
    Offset end,
  ) {
    final mirrorPaint = Paint()
      ..shader = const LinearGradient(
        colors: [
          Color(0xFF90A4AE),
          Color(0xFFECEFF1),
          Color(0xFF607D8B),
        ],
      ).createShader(
        Rect.fromPoints(start, end),
      )
      ..strokeWidth = 14
      ..strokeCap = StrokeCap.round;

    canvas.drawLine(
      start,
      end,
      mirrorPaint,
    );

    final edgePaint = Paint()
      ..color = Colors.blueGrey.shade800
      ..strokeWidth = 2;

    canvas.drawLine(
      start,
      end,
      edgePaint,
    );

    final direction = _normalized(
      end - start,
    );

    final normal = Offset(
      -direction.dy,
      direction.dx,
    );

    final tickPaint = Paint()
      ..color = Colors.blueGrey.withValues(alpha: 0.55)
      ..strokeWidth = 2;

    for (int i = 0; i < 14; i++) {
      final t = i / 13;

      final point = Offset(
        start.dx + (end.dx - start.dx) * t,
        start.dy + (end.dy - start.dy) * t,
      );

      canvas.drawLine(
        point - normal * 6,
        point + normal * 6,
        tickPaint,
      );
    }
  }

  void _drawNormal(
    Canvas canvas,
    Offset hitPoint,
    Offset normal,
    Size size,
  ) {
    final paint = Paint()
      ..color = Colors.indigo.withValues(alpha: 0.65)
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    final start =
        hitPoint - normal * size.width * 0.25;

    final end =
        hitPoint + normal * size.width * 0.25;

    _drawDashedLine(
      canvas,
      start,
      end,
      paint,
    );
  }

  void _drawDashedLine(
    Canvas canvas,
    Offset start,
    Offset end,
    Paint paint,
  ) {
    final distance = (end - start).distance;

    final direction = _normalized(
      end - start,
    );

    const dashLength = 9.0;
    const gapLength = 7.0;

    double current = 0;

    while (current < distance) {
      final dashStart =
          start + direction * current;

      final dashEnd =
          start +
          direction *
              math.min(
                current + dashLength,
                distance,
              );

      canvas.drawLine(
        dashStart,
        dashEnd,
        paint,
      );

      current += dashLength + gapLength;
    }
  }

  void _drawRay(
    Canvas canvas,
    Offset start,
    Offset end,
    Color color,
    double width,
  ) {
    final paint = Paint()
      ..color = color
      ..strokeWidth = width
      ..strokeCap = StrokeCap.round;

    canvas.drawLine(
      start,
      end,
      paint,
    );
  }

  void _drawParticles(
    Canvas canvas,
    Offset source,
    Offset hitPoint,
    Offset reflectedEnd,
  ) {
    final incoming =
        hitPoint - source;

    final reflected =
        reflectedEnd - hitPoint;

    final incomingLength = incoming.distance;
    final reflectedLength = reflected.distance;

    final particlePaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;

    for (int i = 0; i < 7; i++) {
      final t =
          (animationValue + i / 7) % 1.0;

      if (incomingLength > 1) {
        final point =
            source +
            _normalized(incoming) *
                (incomingLength * t);

        canvas.drawCircle(
          point,
          3,
          particlePaint,
        );
      }

      if (reflectedLength > 1) {
        final point =
            hitPoint +
            _normalized(reflected) *
                (reflectedLength * t);

        canvas.drawCircle(
          point,
          3,
          particlePaint,
        );
      }
    }
  }

  void _drawAngleArcs(
    Canvas canvas,
    Offset source,
    Offset hitPoint,
    Offset reflectedDirection,
    Offset normal,
  ) {
    final incomingDirection =
        _normalized(
      source - hitPoint,
    );

    final incomingAngle =
        math.atan2(
      incomingDirection.dy,
      incomingDirection.dx,
    );

    final normalAngle =
        math.atan2(
      normal.dy,
      normal.dx,
    );

    final reflectedAngle =
        math.atan2(
      reflectedDirection.dy,
      reflectedDirection.dx,
    );

    final radius = 45.0;

    final paint = Paint()
      ..color = Colors.indigo.withValues(alpha: 0.6)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    final incomingSweep =
        _smallAngleDifference(
          normalAngle,
          incomingAngle,
        );

    final reflectedSweep =
        _smallAngleDifference(
          reflectedAngle,
          normalAngle,
        );

    canvas.drawArc(
      Rect.fromCircle(
        center: hitPoint,
        radius: radius,
      ),
      normalAngle,
      incomingSweep,
      false,
      paint,
    );

    canvas.drawArc(
      Rect.fromCircle(
        center: hitPoint,
        radius: radius + 8,
      ),
      normalAngle,
      reflectedSweep,
      false,
      paint,
    );
  }

  double _smallAngleDifference(
    double from,
    double to,
  ) {
    var difference = to - from;

    while (difference > math.pi) {
      difference -= 2 * math.pi;
    }

    while (difference < -math.pi) {
      difference += 2 * math.pi;
    }

    return difference;
  }

  void _drawSource(
    Canvas canvas,
    Offset center,
  ) {
    final glowPaint = Paint()
      ..color = Colors.amber.withValues(alpha: 0.18)
      ..maskFilter = const MaskFilter.blur(
        BlurStyle.normal,
        25,
      );

    canvas.drawCircle(
      center,
      32,
      glowPaint,
    );

    final bulbPaint = Paint()
      ..shader = const RadialGradient(
        colors: [
          Colors.white,
          Color(0xFFFFD54F),
          Color(0xFFFF9800),
        ],
      ).createShader(
        Rect.fromCircle(
          center: center,
          radius: 18,
        ),
      );

    canvas.drawCircle(
      center,
      18,
      bulbPaint,
    );

    final outline = Paint()
      ..color = Colors.orange.shade800
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    canvas.drawCircle(
      center,
      18,
      outline,
    );
  }

  void _drawLabels(
    Canvas canvas,
    Offset source,
    Offset hitPoint,
    Offset reflectedEnd,
    Offset mirrorCenter,
  ) {
    _text(
      canvas,
      'LIGHT SOURCE',
      source + const Offset(-42, 30),
      Colors.orange.shade800,
      11,
    );

    _text(
      canvas,
      'INCIDENT RAY',
      Offset(
        (source.dx + hitPoint.dx) / 2 - 42,
        (source.dy + hitPoint.dy) / 2 - 18,
      ),
      Colors.deepOrange,
      11,
    );

    _text(
      canvas,
      'REFLECTED RAY',
      Offset(
        (hitPoint.dx + reflectedEnd.dx) / 2 - 48,
        (hitPoint.dy + reflectedEnd.dy) / 2 - 18,
      ),
      Colors.deepOrange,
      11,
    );

    _text(
      canvas,
      'MIRROR',
      mirrorCenter + const Offset(-25, 35),
      Colors.blueGrey.shade700,
      11,
    );

    if (showAngles) {
      _text(
        canvas,
        'i',
        hitPoint + const Offset(-45, -10),
        Colors.indigo,
        18,
      );

      _text(
        canvas,
        'r',
        hitPoint + const Offset(25, -10),
        Colors.indigo,
        18,
      );
    }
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
    covariant _ReflectionPainter oldDelegate,
  ) {
    return oldDelegate.sourcePosition != sourcePosition ||
        oldDelegate.mirrorAngle != mirrorAngle ||
        oldDelegate.showNormal != showNormal ||
        oldDelegate.showAngles != showAngles ||
        oldDelegate.showLabels != showLabels ||
        oldDelegate.showParticles != showParticles ||
        oldDelegate.animationValue != animationValue;
  }
}