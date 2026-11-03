import 'dart:math' as math;
import 'package:flutter/material.dart';

class CircuitSimulationScreen extends StatefulWidget {
  const CircuitSimulationScreen({super.key});

  @override
  State<CircuitSimulationScreen> createState() =>
      _CircuitSimulationScreenState();
}

enum CircuitMode {
  series,
  parallel,
}

enum CircuitComponentType {
  battery,
  bulb,
  switchComponent,
}

class _CircuitComponent {
  final String id;
  final CircuitComponentType type;
  Offset position;

  _CircuitComponent({
    required this.id,
    required this.type,
    required this.position,
  });
}

class _CircuitSimulationScreenState extends State<CircuitSimulationScreen>
    with SingleTickerProviderStateMixin {
  late final AnimationController _currentController;

  CircuitMode _mode = CircuitMode.series;
  bool _switchOn = true;
  double _voltage = 6.0;

  final List<_CircuitComponent> _components = [
    _CircuitComponent(
      id: 'battery',
      type: CircuitComponentType.battery,
      position: const Offset(70, 190),
    ),
    _CircuitComponent(
      id: 'switch',
      type: CircuitComponentType.switchComponent,
      position: const Offset(280, 90),
    ),
    _CircuitComponent(
      id: 'bulb1',
      type: CircuitComponentType.bulb,
      position: const Offset(500, 190),
    ),
  ];

  int _bulbCounter = 1;

  @override
  void initState() {
    super.initState();

    _currentController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    )..repeat();
  }

  @override
  void dispose() {
    _currentController.dispose();
    super.dispose();
  }

  int get bulbCount => _components
      .where((component) => component.type == CircuitComponentType.bulb)
      .length;

  bool get hasBattery => _components.any(
        (component) => component.type == CircuitComponentType.battery,
      );

  bool get hasSwitch => _components.any(
        (component) => component.type == CircuitComponentType.switchComponent,
      );

  double get brightness {
    if (!_switchOn || !hasBattery || bulbCount == 0) {
      return 0.08;
    }

    if (_mode == CircuitMode.series) {
      final resistance = bulbCount * 10.0;
      final current = _voltage / resistance;
      return (current / 0.5).clamp(0.15, 1.0);
    }

    final current = _voltage / 10.0;
    return (current / 1.0).clamp(0.15, 1.0);
  }

  String get statusText {
    if (!hasBattery) {
      return 'Add a battery to start the circuit.';
    }

    if (bulbCount == 0) {
      return 'Add at least one bulb to observe the circuit.';
    }

    if (!_switchOn) {
      return 'The switch is open. Current cannot flow.';
    }

    if (_mode == CircuitMode.series) {
      if (bulbCount == 1) {
        return 'The circuit is complete. Current flows through the bulb.';
      }

      return 'The bulbs share one path. Adding bulbs increases total resistance.';
    }

    return 'Each bulb has its own branch and receives the battery voltage.';
  }

  String get explanationText {
    if (!_switchOn) {
      return 'The switch is OFF, so the circuit is open. There is no continuous path for electric current.';
    }

    if (_mode == CircuitMode.series) {
      return 'In a series circuit, the same current passes through every bulb. '
          'Adding more bulbs increases the total resistance, so the bulbs become dimmer.';
    }

    return 'In a parallel circuit, each bulb is connected across the battery. '
        'Each branch receives the battery voltage, so adding another branch does not significantly dim the existing bulbs in this visual model.';
  }

  void _addBulb() {
    if (bulbCount >= 4) return;

    setState(() {
      _bulbCounter++;

      _components.add(
        _CircuitComponent(
          id: 'bulb$_bulbCounter',
          type: CircuitComponentType.bulb,
          position: Offset(
            350 + ((_bulbCounter - 1) % 3) * 130,
            _mode == CircuitMode.series ? 190 : 170,
          ),
        ),
      );
    });
  }

  void _removeBulb() {
    final bulbs = _components
        .where((component) => component.type == CircuitComponentType.bulb)
        .toList();

    if (bulbs.length <= 1) return;

    setState(() {
      _components.removeWhere((component) => component.id == bulbs.last.id);
    });
  }

  void _resetExperiment() {
    setState(() {
      _mode = CircuitMode.series;
      _switchOn = true;
      _voltage = 6.0;
      _bulbCounter = 1;

      _components
        ..clear()
        ..add(
          _CircuitComponent(
            id: 'battery',
            type: CircuitComponentType.battery,
            position: const Offset(70, 190),
          ),
        )
        ..add(
          _CircuitComponent(
            id: 'switch',
            type: CircuitComponentType.switchComponent,
            position: const Offset(280, 90),
          ),
        )
        ..add(
          _CircuitComponent(
            id: 'bulb1',
            type: CircuitComponentType.bulb,
            position: const Offset(500, 190),
          ),
        );
    });
  }

  void _changeMode(CircuitMode mode) {
    setState(() {
      _mode = mode;

      for (final component in _components) {
        if (component.type == CircuitComponentType.bulb) {
          component.position = Offset(
            component.position.dx,
            mode == CircuitMode.series ? 190 : 170,
          );
        }
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF4F7FB),
      appBar: AppBar(
        title: const Text(
          'Electricity Lab',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        centerTitle: true,
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF182230),
        elevation: 0,
        actions: [
          IconButton(
            tooltip: 'Reset experiment',
            onPressed: _resetExperiment,
            icon: const Icon(Icons.restart_alt_rounded),
          ),
          const SizedBox(width: 8),
        ],
      ),
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            final wide = constraints.maxWidth >= 900;

            if (wide) {
              return Row(
                children: [
                  Expanded(
                    flex: 7,
                    child: _buildSimulationArea(),
                  ),
                  SizedBox(
                    width: 340,
                    child: _buildControlPanel(),
                  ),
                ],
              );
            }

            return SingleChildScrollView(
              child: Column(
                children: [
                  _buildSimulationArea(),
                  _buildControlPanel(),
                ],
              ),
            );
          },
        ),
      ),
    );
  }

  Widget _buildSimulationArea() {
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
                    color: Colors.blue.withValues(alpha: 0.1),
                    borderRadius: BorderRadius.circular(14),
                  ),
                  child: const Icon(
                    Icons.electric_bolt_rounded,
                    color: Colors.blue,
                  ),
                ),
                const SizedBox(width: 12),
                const Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        'Build your circuit',
                        style: TextStyle(
                          fontSize: 20,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      SizedBox(height: 3),
                      Text(
                        'Experiment with voltage, bulbs and circuit type.',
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
                    'VISUAL MODEL',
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
            height: 440,
            child: AnimatedBuilder(
              animation: _currentController,
              builder: (context, child) {
                return CustomPaint(
                  painter: _CircuitPainter(
                    mode: _mode,
                    switchOn: _switchOn,
                    voltage: _voltage,
                    bulbCount: bulbCount,
                    brightness: brightness,
                    animationValue: _currentController.value,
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
    final active = _switchOn && hasBattery && bulbCount > 0;

    return AnimatedContainer(
      duration: const Duration(milliseconds: 300),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: active
            ? Colors.green.withValues(alpha: 0.07)
            : Colors.orange.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: active
              ? Colors.green.withValues(alpha: 0.18)
              : Colors.orange.withValues(alpha: 0.2),
        ),
      ),
      child: Row(
        children: [
          Icon(
            active
                ? Icons.check_circle_rounded
                : Icons.info_outline_rounded,
            color: active ? Colors.green : Colors.orange,
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              statusText,
              style: const TextStyle(
                fontWeight: FontWeight.w600,
                height: 1.4,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildControlPanel() {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(0, 16, 16, 16),
      child: Column(
        children: [
          _buildControlCard(
            title: 'Power',
            icon: Icons.battery_charging_full_rounded,
            child: Column(
              children: [
                Row(
                  children: [
                    const Text(
                      'Battery voltage',
                      style: TextStyle(fontWeight: FontWeight.w600),
                    ),
                    const Spacer(),
                    Text(
                      '${_voltage.toStringAsFixed(1)} V',
                      style: const TextStyle(
                        fontWeight: FontWeight.bold,
                        color: Colors.blue,
                      ),
                    ),
                  ],
                ),
                Slider(
                  value: _voltage,
                  min: 1.5,
                  max: 12,
                  divisions: 21,
                  label: '${_voltage.toStringAsFixed(1)} V',
                  onChanged: (value) {
                    setState(() {
                      _voltage = value;
                    });
                  },
                ),
                SwitchListTile(
                  contentPadding: EdgeInsets.zero,
                  title: const Text(
                    'Switch',
                    style: TextStyle(fontWeight: FontWeight.w600),
                  ),
                  subtitle: Text(
                    _switchOn ? 'Circuit ON' : 'Circuit OFF',
                  ),
                  value: _switchOn,
                  onChanged: (value) {
                    setState(() {
                      _switchOn = value;
                    });
                  },
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          _buildControlCard(
            title: 'Circuit type',
            icon: Icons.account_tree_rounded,
            child: Row(
              children: [
                Expanded(
                  child: _modeButton(
                    title: 'Series',
                    icon: Icons.linear_scale_rounded,
                    selected: _mode == CircuitMode.series,
                    onTap: () => _changeMode(CircuitMode.series),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: _modeButton(
                    title: 'Parallel',
                    icon: Icons.call_split_rounded,
                    selected: _mode == CircuitMode.parallel,
                    onTap: () => _changeMode(CircuitMode.parallel),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          _buildControlCard(
            title: 'Bulbs',
            icon: Icons.lightbulb_rounded,
            child: Row(
              children: [
                _roundControlButton(
                  icon: Icons.remove_rounded,
                  onPressed: bulbCount > 1 ? _removeBulb : null,
                ),
                Expanded(
                  child: Center(
                    child: Column(
                      children: [
                        Text(
                          '$bulbCount',
                          style: const TextStyle(
                            fontSize: 30,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        const Text(
                          'bulbs',
                          style: TextStyle(color: Colors.black54),
                        ),
                      ],
                    ),
                  ),
                ),
                _roundControlButton(
                  icon: Icons.add_rounded,
                  onPressed: bulbCount < 4 ? _addBulb : null,
                ),
              ],
            ),
          ),
          const SizedBox(height: 12),
          _buildExplanationCard(),
          const SizedBox(height: 12),
          SizedBox(
            width: double.infinity,
            child: OutlinedButton.icon(
              onPressed: _resetExperiment,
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

  Widget _buildControlCard({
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
              Icon(icon, size: 20, color: Colors.blue),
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

  Widget _modeButton({
    required String title,
    required IconData icon,
    required bool selected,
    required VoidCallback onTap,
  }) {
    return InkWell(
      borderRadius: BorderRadius.circular(14),
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 200),
        padding: const EdgeInsets.symmetric(
          horizontal: 10,
          vertical: 13,
        ),
        decoration: BoxDecoration(
          color: selected
              ? Colors.blue.withValues(alpha: 0.1)
              : Colors.grey.withValues(alpha: 0.06),
          borderRadius: BorderRadius.circular(14),
          border: Border.all(
            color: selected
                ? Colors.blue.withValues(alpha: 0.4)
                : Colors.grey.withValues(alpha: 0.15),
          ),
        ),
        child: Column(
          children: [
            Icon(
              icon,
              color: selected ? Colors.blue : Colors.black54,
            ),
            const SizedBox(height: 6),
            Text(
              title,
              style: TextStyle(
                fontWeight: FontWeight.w600,
                color: selected ? Colors.blue : Colors.black87,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _roundControlButton({
    required IconData icon,
    required VoidCallback? onPressed,
  }) {
    return IconButton.filledTonal(
      onPressed: onPressed,
      icon: Icon(icon),
      iconSize: 22,
    );
  }

  Widget _buildExplanationCard() {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: [
            Colors.indigo.withValues(alpha: 0.08),
            Colors.blue.withValues(alpha: 0.04),
          ],
        ),
        borderRadius: BorderRadius.circular(22),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const Row(
            children: [
              Icon(
                Icons.school_rounded,
                color: Colors.indigo,
              ),
              SizedBox(width: 8),
              Text(
                'What is happening?',
                style: TextStyle(
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            explanationText,
            style: const TextStyle(
              height: 1.5,
              color: Colors.black87,
            ),
          ),
        ],
      ),
    );
  }
}

class _CircuitPainter extends CustomPainter {
  final CircuitMode mode;
  final bool switchOn;
  final double voltage;
  final int bulbCount;
  final double brightness;
  final double animationValue;

  _CircuitPainter({
    required this.mode,
    required this.switchOn,
    required this.voltage,
    required this.bulbCount,
    required this.brightness,
    required this.animationValue,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final width = size.width;
    final height = size.height;

    final centerY = height * 0.52;

    final batteryX = width * 0.15;
    final switchX = width * 0.48;
    final rightX = width * 0.84;

    final wirePaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 5
      ..strokeCap = StrokeCap.round
      ..color = switchOn
          ? Colors.blueGrey.shade700
          : Colors.grey.shade400;

    final activeWirePaint = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3
      ..strokeCap = StrokeCap.round
      ..color = Colors.lightBlue.withValues(alpha: 0.7);

    if (mode == CircuitMode.series) {
      _paintSeriesCircuit(
        canvas,
        size,
        centerY,
        batteryX,
        switchX,
        rightX,
        wirePaint,
        activeWirePaint,
      );
    } else {
      _paintParallelCircuit(
        canvas,
        size,
        centerY,
        batteryX,
        switchX,
        rightX,
        wirePaint,
        activeWirePaint,
      );
    }

    _paintBattery(canvas, Offset(batteryX, centerY));

    _paintSwitch(
      canvas,
      Offset(switchX, centerY - 130),
    );

    _paintVoltageLabel(
      canvas,
      Offset(batteryX, centerY + 90),
    );

    _paintCurrentDots(canvas, size);

    _paintModeLabel(canvas, size);
  }

  void _paintSeriesCircuit(
    Canvas canvas,
    Size size,
    double centerY,
    double batteryX,
    double switchX,
    double rightX,
    Paint wirePaint,
    Paint activeWirePaint,
  ) {
    final topY = centerY - 130;
    final bottomY = centerY + 130;

    final path = Path()
      ..moveTo(batteryX, centerY - 35)
      ..lineTo(batteryX, topY)
      ..lineTo(switchX - 50, topY)
      ..lineTo(switchX + 50, topY)
      ..lineTo(rightX, topY)
      ..lineTo(rightX, bottomY)
      ..lineTo(batteryX, bottomY)
      ..lineTo(batteryX, centerY + 35);

    canvas.drawPath(path, wirePaint);

    final bulbSpacing = (rightX - switchX - 100) /
        math.max(1, bulbCount);

    for (int i = 0; i < bulbCount; i++) {
      final x = switchX + 100 + bulbSpacing * (i + 0.5);

      final bulbPoint = Offset(x, centerY);

      canvas.drawLine(
        Offset(x, topY),
        Offset(x, centerY - 34),
        wirePaint,
      );

      canvas.drawLine(
        Offset(x, centerY + 34),
        Offset(x, bottomY),
        wirePaint,
      );

      _paintBulb(canvas, bulbPoint, i);
    }

    if (switchOn) {
      canvas.drawPath(path, activeWirePaint);
    }
  }

  void _paintParallelCircuit(
    Canvas canvas,
    Size size,
    double centerY,
    double batteryX,
    double switchX,
    double rightX,
    Paint wirePaint,
    Paint activeWirePaint,
  ) {
    final topY = centerY - 150;
    final bottomY = centerY + 150;

    final leftPath = Path()
      ..moveTo(batteryX, centerY - 35)
      ..lineTo(batteryX, topY)
      ..lineTo(switchX - 50, topY)
      ..lineTo(switchX + 50, topY)
      ..lineTo(rightX, topY);

    final rightPath = Path()
      ..moveTo(rightX, topY)
      ..lineTo(rightX, bottomY)
      ..lineTo(batteryX, bottomY)
      ..lineTo(batteryX, centerY + 35);

    canvas.drawPath(leftPath, wirePaint);
    canvas.drawPath(rightPath, wirePaint);

    final branchHeight = (rightX - switchX - 50) /
        math.max(1, bulbCount);

    for (int i = 0; i < bulbCount; i++) {
      final y = centerY - 90 + i * 90;

      final branchX = switchX + 120;

      canvas.drawLine(
        Offset(branchX, topY),
        Offset(branchX, y - 35),
        wirePaint,
      );

      canvas.drawLine(
        Offset(branchX, y + 35),
        Offset(branchX, bottomY),
        wirePaint,
      );

      _paintBulb(
        canvas,
        Offset(branchX, y),
        i,
      );
    }

    if (switchOn) {
      canvas.drawPath(leftPath, activeWirePaint);
      canvas.drawPath(rightPath, activeWirePaint);
    }
  }

  void _paintBattery(Canvas canvas, Offset center) {
    final positivePaint = Paint()
      ..color = Colors.redAccent
      ..strokeWidth = 6
      ..strokeCap = StrokeCap.round;

    final negativePaint = Paint()
      ..color = Colors.blueGrey
      ..strokeWidth = 6
      ..strokeCap = StrokeCap.round;

    canvas.drawLine(
      Offset(center.dx - 12, center.dy - 28),
      Offset(center.dx - 12, center.dy + 28),
      positivePaint,
    );

    canvas.drawLine(
      Offset(center.dx + 12, center.dy - 16),
      Offset(center.dx + 12, center.dy + 16),
      negativePaint,
    );

    final textPainter = TextPainter(
      text: TextSpan(
        text: '+',
        style: TextStyle(
          color: Colors.redAccent,
          fontWeight: FontWeight.bold,
          fontSize: 18,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();

    textPainter.paint(
      canvas,
      Offset(center.dx - 30, center.dy - 10),
    );

    final minusPainter = TextPainter(
      text: TextSpan(
        text: '−',
        style: TextStyle(
          color: Colors.blueGrey,
          fontWeight: FontWeight.bold,
          fontSize: 18,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();

    minusPainter.paint(
      canvas,
      Offset(center.dx + 24, center.dy - 10),
    );
  }

  void _paintSwitch(Canvas canvas, Offset center) {
    final basePaint = Paint()
      ..color = Colors.blueGrey.shade700
      ..strokeWidth = 5
      ..strokeCap = StrokeCap.round;

    canvas.drawCircle(center.translate(-35, 0), 7, basePaint);
    canvas.drawCircle(center.translate(35, 0), 7, basePaint);

    canvas.drawLine(
      center.translate(-35, 0),
      center.translate(
        _switchAngleEnd.dx,
        _switchAngleEnd.dy,
      ),
      basePaint,
    );

    final labelPainter = TextPainter(
      text: TextSpan(
        text: switchOn ? 'ON' : 'OFF',
        style: TextStyle(
          fontSize: 13,
          fontWeight: FontWeight.bold,
          color: switchOn ? Colors.green : Colors.grey,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();

    labelPainter.paint(
      canvas,
      Offset(
        center.dx - labelPainter.width / 2,
        center.dy + 25,
      ),
    );
  }

  Offset get _switchAngleEnd {
    if (switchOn) {
      return const Offset(35, 0);
    }

    return const Offset(10, -30);
  }

  void _paintBulb(Canvas canvas, Offset center, int index) {
    final glowStrength = switchOn ? brightness : 0.05;

    if (glowStrength > 0.1) {
      final glowPaint = Paint()
        ..color = Colors.amber.withValues(
          alpha: 0.18 * glowStrength,
        )
        ..maskFilter = const MaskFilter.blur(
          BlurStyle.normal,
          25,
        );

      canvas.drawCircle(
        center,
        35,
        glowPaint,
      );
    }

    final bulbPaint = Paint()
      ..color = Colors.amber.withValues(
        alpha: 0.2 + 0.8 * glowStrength,
      )
      ..style = PaintingStyle.fill;

    canvas.drawCircle(
      center,
      24,
      bulbPaint,
    );

    final outlinePaint = Paint()
      ..color = Colors.orange.shade800
      ..style = PaintingStyle.stroke
      ..strokeWidth = 3;

    canvas.drawCircle(
      center,
      24,
      outlinePaint,
    );

    final filamentPaint = Paint()
      ..color = Colors.deepOrange
      ..strokeWidth = 2
      ..style = PaintingStyle.stroke;

    final filament = Path()
      ..moveTo(center.dx - 9, center.dy + 3)
      ..quadraticBezierTo(
        center.dx,
        center.dy - 10,
        center.dx + 9,
        center.dy + 3,
      );

    canvas.drawPath(
      filament,
      filamentPaint,
    );

    canvas.drawLine(
      Offset(center.dx - 9, center.dy + 27),
      Offset(center.dx + 9, center.dy + 27),
      outlinePaint,
    );
  }

  void _paintVoltageLabel(Canvas canvas, Offset center) {
    final painter = TextPainter(
      text: TextSpan(
        text: '${voltage.toStringAsFixed(1)} V',
        style: const TextStyle(
          fontSize: 14,
          fontWeight: FontWeight.bold,
          color: Colors.blue,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();

    painter.paint(
      canvas,
      Offset(
        center.dx - painter.width / 2,
        center.dy,
      ),
    );
  }

  void _paintCurrentDots(Canvas canvas, Size size) {
    if (!switchOn || bulbCount == 0) return;

    final dotPaint = Paint()
      ..color = Colors.lightBlueAccent
      ..style = PaintingStyle.fill;

    final width = size.width;
    final centerY = size.height * 0.52;

    final progress = animationValue;

    if (mode == CircuitMode.series) {
      final startX = width * 0.15;
      final endX = width * 0.84;

      for (int i = 0; i < 8; i++) {
        final p = (progress + i / 8) % 1.0;

        final x = startX + (endX - startX) * p;

        canvas.drawCircle(
          Offset(x, centerY - 130),
          4,
          dotPaint,
        );
      }
    } else {
      final branchX = width * 0.64;

      for (int i = 0; i < 6; i++) {
        final p = (progress + i / 6) % 1.0;

        final y = centerY - 150 + 300 * p;

        canvas.drawCircle(
          Offset(branchX, y),
          4,
          dotPaint,
        );
      }
    }
  }

  void _paintModeLabel(Canvas canvas, Size size) {
    final painter = TextPainter(
      text: TextSpan(
        text: mode == CircuitMode.series
            ? 'SERIES CIRCUIT'
            : 'PARALLEL CIRCUIT',
        style: TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          letterSpacing: 1.2,
          color: Colors.blueGrey.shade600,
        ),
      ),
      textDirection: TextDirection.ltr,
    )..layout();

    painter.paint(
      canvas,
      Offset(
        size.width / 2 - painter.width / 2,
        22,
      ),
    );
  }

  @override
  bool shouldRepaint(covariant _CircuitPainter oldDelegate) {
    return oldDelegate.mode != mode ||
        oldDelegate.switchOn != switchOn ||
        oldDelegate.voltage != voltage ||
        oldDelegate.bulbCount != bulbCount ||
        oldDelegate.brightness != brightness ||
        oldDelegate.animationValue != animationValue;
  }
}