import 'dart:math' as math;
import 'package:flutter/material.dart';

class MagneticFieldSimulationScreen extends StatefulWidget {
  const MagneticFieldSimulationScreen({super.key});

  @override
  State<MagneticFieldSimulationScreen> createState() =>
      _MagneticFieldSimulationScreenState();
}

class _MagneticFieldSimulationScreenState
    extends State<MagneticFieldSimulationScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _animationController;

  Offset _magnetPosition = const Offset(0.5, 0.5);

  double _magnetStrength = 1.0;

  bool _northOnLeft = true;
  bool _showFieldLines = true;
  bool _showCompass = true;
  bool _showLabels = true;

  final List<_CompassPoint> _compasses = [
    _CompassPoint(const Offset(0.72, 0.35)),
    _CompassPoint(const Offset(0.70, 0.65)),
    _CompassPoint(const Offset(0.30, 0.35)),
    _CompassPoint(const Offset(0.30, 0.65)),
  ];

  @override
  void initState() {
    super.initState();

    _animationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  void _resetSimulation() {
    setState(() {
      _magnetPosition = const Offset(0.5, 0.5);
      _magnetStrength = 1.0;
      _northOnLeft = true;
      _showFieldLines = true;
      _showCompass = true;
      _showLabels = true;

      _compasses
        ..clear()
        ..addAll([
          _CompassPoint(const Offset(0.72, 0.35)),
          _CompassPoint(const Offset(0.70, 0.65)),
          _CompassPoint(const Offset(0.30, 0.35)),
          _CompassPoint(const Offset(0.30, 0.65)),
        ]);
    });
  }

  void _togglePoles() {
    setState(() {
      _northOnLeft = !_northOnLeft;
    });
  }

  void _addCompass() {
    if (_compasses.length >= 10) return;

    final index = _compasses.length;

    final positions = [
      const Offset(0.22, 0.50),
      const Offset(0.78, 0.50),
      const Offset(0.50, 0.20),
      const Offset(0.50, 0.80),
      const Offset(0.18, 0.25),
      const Offset(0.82, 0.25),
    ];

    setState(() {
      _compasses.add(
        _CompassPoint(
          positions[index % positions.length],
        ),
      );
    });
  }

  void _removeCompass() {
    if (_compasses.isEmpty) return;

    setState(() {
      _compasses.removeLast();
    });
  }

  String get strengthText {
    if (_magnetStrength < 0.8) {
      return 'Weak';
    }

    if (_magnetStrength < 1.6) {
      return 'Medium';
    }

    return 'Strong';
  }

  String get learningMessage {
    if (_magnetStrength >= 1.6) {
      return 'A stronger magnet produces a stronger magnetic field. '
          'Notice how the field extends farther from the magnet.';
    }

    if (!_northOnLeft) {
      return 'The poles have been reversed. The magnetic field direction changes, '
          'and the compass needles respond to the new field direction.';
    }

    return 'Magnetic field lines show the direction and relative strength '
        'of a magnetic field. Outside a bar magnet, they go from North to South.';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F7FB),
      appBar: AppBar(
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF17202A),
        elevation: 0,
        title: const Text(
          'Magnetic Field Explorer',
          style: TextStyle(
            fontWeight: FontWeight.bold,
          ),
        ),
        centerTitle: true,
        actions: [
          IconButton(
            tooltip: 'Reset',
            onPressed: _resetSimulation,
            icon: const Icon(Icons.restart_alt_rounded),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final isWide = constraints.maxWidth >= 950;

            if (isWide) {
              return Row(
                children: [
                  Expanded(
                    flex: 7,
                    child: _buildSimulationCard(),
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
                  _buildSimulationCard(),
                  _buildControls(),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildSimulationCard() {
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
                    color: Colors.indigo.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: const Icon(
                    Icons.bolt_rounded,
                    color: Colors.indigo,
                  ),
                ),
                const SizedBox(width: 12),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Explore magnetic fields',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 3),
                      Text(
                        'Move the magnet and observe the field.',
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
                    color: Colors.indigo.withValues(alpha: 0.08),
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: const Text(
                    'VIRTUAL LAB',
                    style: TextStyle(
                      fontSize: 11,
                      fontWeight: FontWeight.bold,
                      color: Colors.indigo,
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
                        final boxWidth = constraints.maxWidth;
                        final boxHeight = constraints.maxHeight;

                        final dx = details.localPosition.dx / boxWidth;
                        final dy = details.localPosition.dy / boxHeight;

                        setState(() {
                          _magnetPosition = Offset(
                            dx.clamp(0.18, 0.82),
                            dy.clamp(0.22, 0.78),
                          );
                        });
                      },
                      child: CustomPaint(
                        painter: _MagneticFieldPainter(
                          magnetPosition: _magnetPosition,
                          strength: _magnetStrength,
                          northOnLeft: _northOnLeft,
                          showFieldLines: _showFieldLines,
                          showCompass: _showCompass,
                          showLabels: _showLabels,
                          compasses: _compasses,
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
        color: Colors.indigo.withValues(alpha: 0.06),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: Colors.indigo.withValues(alpha: 0.12),
        ),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Icon(
            Icons.school_rounded,
            color: Colors.indigo,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              learningMessage,
              style: const TextStyle(
                height: 1.45,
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
            title: 'Magnet',
            icon: Icons.linear_scale_rounded,
            child: Column(
              children: [
                Row(
                  children: [
                    const Text(
                      'Magnet strength',
                      style: TextStyle(
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                    const Spacer(),
                    Text(
                      strengthText,
                      style: const TextStyle(
                        color: Colors.indigo,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ],
                ),
                Slider(
                  value: _magnetStrength,
                  min: 0.4,
                  max: 2.2,
                  divisions: 18,
                  label: strengthText,
                  onChanged: (value) {
                    setState(() {
                      _magnetStrength = value;
                    });
                  },
                ),
                const SizedBox(height: 4),
                SizedBox(
                  width: double.infinity,
                  child: ElevatedButton.icon(
                    onPressed: _togglePoles,
                    icon: const Icon(Icons.swap_horiz_rounded),
                    label: const Text('Reverse Poles'),
                    style: ElevatedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 14),
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(14),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          _controlCard(
            title: 'Compasses',
            icon: Icons.explore_rounded,
            child: Column(
              children: [
                Row(
                  children: [
                    const Expanded(
                      child: Text(
                        'Compass needles',
                        style: TextStyle(
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                    Text(
                      '${_compasses.length}',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.indigo,
                      ),
                    ),
                  ],
                ),
                const SizedBox(height: 12),
                Row(
                  children: [
                    Expanded(
                      child: OutlinedButton.icon(
                        onPressed:
                            _compasses.isEmpty ? null : _removeCompass,
                        icon: const Icon(Icons.remove_rounded),
                        label: const Text('Remove'),
                      ),
                    ),
                    const SizedBox(width: 10),
                    Expanded(
                      child: ElevatedButton.icon(
                        onPressed:
                            _compasses.length >= 10 ? null : _addCompass,
                        icon: const Icon(Icons.add_rounded),
                        label: const Text('Add'),
                      ),
                    ),
                  ],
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
                  title: const Text('Field lines'),
                  value: _showFieldLines,
                  onChanged: (value) {
                    setState(() {
                      _showFieldLines = value;
                    });
                  },
                ),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text('Compasses'),
                  value: _showCompass,
                  onChanged: (value) {
                    setState(() {
                      _showCompass = value;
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
              ],
            ),
          ),
          const SizedBox(height: 12),
          _buildLearningCard(),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: _resetSimulation,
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
                color: Colors.indigo,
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
                color: Colors.orange,
              ),
              SizedBox(width: 8),
              Text(
                'Remember',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ],
          ),
          SizedBox(height: 12),
          Text(
            '• Magnetic field lines are imaginary lines used to represent a magnetic field.',
            style: TextStyle(height: 1.45),
          ),
          SizedBox(height: 6),
          Text(
            '• Outside a bar magnet, field lines are directed from North to South.',
            style: TextStyle(height: 1.45),
          ),
          SizedBox(height: 6),
          Text(
            '• A compass needle aligns itself with the magnetic field.',
            style: TextStyle(height: 1.45),
          ),
          SizedBox(height: 6),
          Text(
            '• Closer field lines indicate a stronger magnetic field.',
            style: TextStyle(height: 1.45),
          ),
        ],
      ),
    );
  }
}

class _CompassPoint {
  Offset position;

  _CompassPoint(this.position);
}

class _MagneticFieldPainter extends CustomPainter {
  final Offset magnetPosition;
  final double strength;
  final bool northOnLeft;
  final bool showFieldLines;
  final bool showCompass;
  final bool showLabels;
  final List<_CompassPoint> compasses;
  final double animationValue;

  _MagneticFieldPainter({
    required this.magnetPosition,
    required this.strength,
    required this.northOnLeft,
    required this.showFieldLines,
    required this.showCompass,
    required this.showLabels,
    required this.compasses,
    required this.animationValue,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final background = Paint()
      ..shader = const LinearGradient(
        begin: Alignment.topLeft,
        end: Alignment.bottomRight,
        colors: [
          Color(0xFFF9FBFF),
          Color(0xFFF1F5FC),
        ],
      ).createShader(
        Rect.fromLTWH(0, 0, size.width, size.height),
      );

    canvas.drawRect(
      Rect.fromLTWH(0, 0, size.width, size.height),
      background,
    );

    final magnet = Offset(
      magnetPosition.dx * size.width,
      magnetPosition.dy * size.height,
    );

    if (showFieldLines) {
      _drawFieldLines(
        canvas,
        size,
        magnet,
      );
    }

    if (showCompass) {
      _drawCompasses(
        canvas,
        size,
        magnet,
      );
    }

    _drawMagnet(
      canvas,
      magnet,
    );

    _drawInstructions(
      canvas,
      size,
    );
  }

  void _drawFieldLines(
    Canvas canvas,
    Size size,
    Offset magnet,
  ) {
    final baseRadius = 85.0 + strength * 35;

    for (int i = 0; i < 9; i++) {
      final radius = baseRadius + i * 23;

      final rect = Rect.fromCenter(
        center: magnet,
        width: radius * 2.2,
        height: radius * 1.35,
      );

      final paint = Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = i < 3 ? 2.1 : 1.3
        ..color = Colors.indigo.withValues(
          alpha: math.max(0.08, 0.24 - i * 0.018),
        );

      final path = Path();

      final left = rect.left;
      final right = rect.right;
      final top = rect.top;
      final bottom = rect.bottom;

      path.moveTo(
        left,
        magnet.dy,
      );

      path.cubicTo(
        left - radius * 0.25,
        top,
        right + radius * 0.25,
        top,
        right,
        magnet.dy,
      );

      path.cubicTo(
        right + radius * 0.25,
        bottom,
        left - radius * 0.25,
        bottom,
        left,
        magnet.dy,
      );

      canvas.drawPath(path, paint);

      _drawFieldArrow(
        canvas,
        magnet,
        radius,
        i,
      );
    }

    _drawAnimatedFieldParticles(
      canvas,
      magnet,
      size,
    );
  }

  void _drawFieldArrow(
    Canvas canvas,
    Offset magnet,
    double radius,
    int index,
  ) {
    final angle = math.pi * 0.15 + index * 0.18;

    final start = Offset(
      magnet.dx + math.cos(angle) * radius * 0.55,
      magnet.dy + math.sin(angle) * radius * 0.38,
    );

    final end = Offset(
      magnet.dx + math.cos(angle + 0.15) * radius * 0.7,
      magnet.dy + math.sin(angle + 0.15) * radius * 0.48,
    );

    final paint = Paint()
      ..color = Colors.indigo.withValues(alpha: 0.38)
      ..strokeWidth = 1.4
      ..style = PaintingStyle.stroke;

    canvas.drawLine(
      start,
      end,
      paint,
    );
  }

  void _drawAnimatedFieldParticles(
    Canvas canvas,
    Offset magnet,
    Size size,
  ) {
    final particlePaint = Paint()
      ..color = Colors.indigo.withValues(alpha: 0.55);

    for (int i = 0; i < 18; i++) {
      final angle =
          (i / 18) * math.pi * 2 + animationValue * math.pi * 2;

      final radius =
          90 + (i % 5) * 32 + strength * 15;

      final x = magnet.dx + math.cos(angle) * radius * 1.25;
      final y = magnet.dy + math.sin(angle) * radius * 0.72;

      if (x > 0 &&
          x < size.width &&
          y > 0 &&
          y < size.height) {
        canvas.drawCircle(
          Offset(x, y),
          2.4,
          particlePaint,
        );
      }
    }
  }

  void _drawMagnet(
    Canvas canvas,
    Offset center,
  ) {
    final width = 180.0;
    final height = 58.0;

    final rect = Rect.fromCenter(
      center: center,
      width: width,
      height: height,
    );

    final leftRect = Rect.fromLTWH(
      rect.left,
      rect.top,
      width / 2,
      height,
    );

    final rightRect = Rect.fromLTWH(
      rect.left + width / 2,
      rect.top,
      width / 2,
      height,
    );

    final northColor =
        northOnLeft ? Colors.redAccent : Colors.blue.shade700;

    final southColor =
        northOnLeft ? Colors.blue.shade700 : Colors.redAccent;

    final leftPaint = Paint()
      ..color = northColor;

    final rightPaint = Paint()
      ..color = southColor;

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        leftRect,
        const Radius.circular(12),
      ),
      leftPaint,
    );

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        rightRect,
        const Radius.circular(12),
      ),
      rightPaint,
    );

    final outlinePaint = Paint()
      ..color = Colors.black.withValues(alpha: 0.15)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        rect,
        const Radius.circular(12),
      ),
      outlinePaint,
    );

    _drawMagnetLetter(
      canvas,
      Offset(
        leftRect.center.dx,
        leftRect.center.dy,
      ),
      northOnLeft ? 'N' : 'S',
    );

    _drawMagnetLetter(
      canvas,
      Offset(
        rightRect.center.dx,
        rightRect.center.dy,
      ),
      northOnLeft ? 'S' : 'N',
    );

    if (showLabels) {
      final painter = TextPainter(
        text: TextSpan(
          text: 'DRAG MAGNET',
          style: TextStyle(
            color: Colors.blueGrey.shade600,
            fontWeight: FontWeight.bold,
            fontSize: 11,
            letterSpacing: 1,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();

      painter.paint(
        canvas,
        Offset(
          center.dx - painter.width / 2,
          rect.bottom + 15,
        ),
      );
    }
  }

  void _drawMagnetLetter(
    Canvas canvas,
    Offset center,
    String letter,
  ) {
    final painter = TextPainter(
      text: TextSpan(
        text: letter,
        style: const TextStyle(
          color: Colors.white,
          fontSize: 24,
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
  }

  void _drawCompasses(
    Canvas canvas,
    Size size,
    Offset magnet,
  ) {
    for (final compass in compasses) {
      final point = Offset(
        compass.position.dx * size.width,
        compass.position.dy * size.height,
      );

      final direction = _fieldDirection(
        point,
        magnet,
      );

      _drawCompass(
        canvas,
        point,
        direction,
      );
    }
  }

  double _fieldDirection(
    Offset point,
    Offset magnet,
  ) {
    final dx = point.dx - magnet.dx;
    final dy = point.dy - magnet.dy;

    final distance = math.sqrt(
      dx * dx + dy * dy,
    );

    if (distance < 1) {
      return 0;
    }

    final baseAngle = math.atan2(dy, dx);

    final horizontalInfluence =
        northOnLeft ? 0.35 : -0.35;

    return baseAngle + horizontalInfluence;
  }

  void _drawCompass(
    Canvas canvas,
    Offset center,
    double angle,
  ) {
    final outerPaint = Paint()
      ..color = Colors.white
      ..style = PaintingStyle.fill;

    final outlinePaint = Paint()
      ..color = Colors.blueGrey.shade500
      ..style = PaintingStyle.stroke
      ..strokeWidth = 2;

    canvas.drawCircle(
      center,
      24,
      outerPaint,
    );

    canvas.drawCircle(
      center,
      24,
      outlinePaint,
    );

    canvas.save();
    canvas.translate(
      center.dx,
      center.dy,
    );
    canvas.rotate(angle);

    final northPaint = Paint()
      ..color = Colors.redAccent;

    final southPaint = Paint()
      ..color = Colors.blueGrey;

    final northPath = Path()
      ..moveTo(0, -16)
      ..lineTo(-5, 2)
      ..lineTo(5, 2)
      ..close();

    final southPath = Path()
      ..moveTo(0, 16)
      ..lineTo(-5, -2)
      ..lineTo(5, -2)
      ..close();

    canvas.drawPath(
      northPath,
      northPaint,
    );

    canvas.drawPath(
      southPath,
      southPaint,
    );

    canvas.restore();

    if (showLabels) {
      final painter = TextPainter(
        text: const TextSpan(
          text: 'N',
          style: TextStyle(
            color: Colors.redAccent,
            fontSize: 8,
            fontWeight: FontWeight.bold,
          ),
        ),
        textDirection: TextDirection.ltr,
      )..layout();

      painter.paint(
        canvas,
        Offset(
          center.dx - painter.width / 2,
          center.dy - 22,
        ),
      );
    }
  }

  void _drawInstructions(
    Canvas canvas,
    Size size,
  ) {
    if (!showLabels) return;

    final painter = TextPainter(
      text: const TextSpan(
        text: 'Drag anywhere in the laboratory to move the magnet',
        style: TextStyle(
          color: Colors.black45,
          fontSize: 12,
          fontWeight: FontWeight.w500,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();

    painter.paint(
      canvas,
      Offset(
        size.width / 2 - painter.width / 2,
        size.height - 28,
      ),
    );
  }

  @override
  bool shouldRepaint(
    covariant _MagneticFieldPainter oldDelegate,
  ) {
    return oldDelegate.magnetPosition != magnetPosition ||
        oldDelegate.strength != strength ||
        oldDelegate.northOnLeft != northOnLeft ||
        oldDelegate.showFieldLines != showFieldLines ||
        oldDelegate.showCompass != showCompass ||
        oldDelegate.showLabels != showLabels ||
        oldDelegate.compasses.length != compasses.length ||
        oldDelegate.animationValue != animationValue;
  }
}