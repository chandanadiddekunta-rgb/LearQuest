import 'dart:math' as math;
import 'package:flutter/material.dart';

class BiologyLabScreen extends StatefulWidget {
  const BiologyLabScreen({super.key});

  @override
  State<BiologyLabScreen> createState() => _BiologyLabScreenState();
}

class _BiologyLabScreenState extends State<BiologyLabScreen> {
  int selectedIndex = 0;

  final List<String> topics = const [
    'Cell',
    'Life Processes',
    'Respiration',
    'Circulation',
    'Nervous System',
    'Plant Control',
    'Reproduction',
    'Heredity',
    'Ecosystem',
    'Environment',
  ];

  final List<IconData> icons = const [
    Icons.biotech_rounded,
    Icons.favorite_rounded,
    Icons.air_rounded,
    Icons.water_drop_rounded,
    Icons.psychology_rounded,
    Icons.eco_rounded,
    Icons.family_restroom_rounded,
  Icons.biotech_rounded,
    Icons.forest_rounded,
    Icons.recycling_rounded,
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF5F7FB),
      appBar: AppBar(
        title: const Text(
          'Biology Virtual Labs',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: Colors.white,
        foregroundColor: const Color(0xFF20232A),
        elevation: 0,
      ),
      body: Column(
        children: [
          _buildTopicSelector(),
          Expanded(
            child: IndexedStack(
              index: selectedIndex,
              children: const [
                CellExplorerLab(),
                LifeProcessesLab(),
                RespirationLab(),
                CirculationLab(),
                NervousSystemLab(),
                PlantCoordinationLab(),
                ReproductionLab(),
                HeredityEvolutionLab(),
                EcosystemLab(),
                EnvironmentalManagementLab(),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildTopicSelector() {
    return Container(
      height: 82,
      color: Colors.white,
      child: ListView.separated(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
        scrollDirection: Axis.horizontal,
        itemCount: topics.length,
        separatorBuilder: (_, __) => const SizedBox(width: 10),
        itemBuilder: (context, index) {
          final selected = selectedIndex == index;

          return GestureDetector(
            onTap: () {
              setState(() {
                selectedIndex = index;
              });
            },
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 220),
              padding: const EdgeInsets.symmetric(horizontal: 15),
              decoration: BoxDecoration(
                color: selected
                    ? const Color(0xFF20A464)
                    : const Color(0xFFF0F2F6),
                borderRadius: BorderRadius.circular(18),
              ),
              child: Row(
                children: [
                  Icon(
                    icons[index],
                    size: 21,
                    color: selected
                        ? Colors.white
                        : const Color(0xFF59606B),
                  ),
                  const SizedBox(width: 7),
                  Text(
                    topics[index],
                    style: TextStyle(
                      color: selected
                          ? Colors.white
                          : const Color(0xFF454A54),
                      fontWeight: FontWeight.w700,
                      fontSize: 12,
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}

/* ============================================================
   COMMON WIDGETS
   ============================================================ */

class BiologyLabPage extends StatelessWidget {
  final String title;
  final String subtitle;
  final Widget simulation;
  final List<Widget> controls;
  final String explanation;

  const BiologyLabPage({
    super.key,
    required this.title,
    required this.subtitle,
    required this.simulation,
    required this.controls,
    required this.explanation,
  });

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 30),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: const TextStyle(
              fontSize: 25,
              fontWeight: FontWeight.bold,
              color: Color(0xFF20232A),
            ),
          ),
          const SizedBox(height: 5),
          Text(
            subtitle,
            style: const TextStyle(
              fontSize: 13,
              color: Color(0xFF747A84),
            ),
          ),
          const SizedBox(height: 16),
          Container(
            width: double.infinity,
            height: 330,
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(24),
              border: Border.all(
                color: const Color(0xFFE2E6EC),
              ),
            ),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(24),
              child: simulation,
            ),
          ),
          const SizedBox(height: 16),
          ...controls,
          const SizedBox(height: 16),
          _InfoCard(
            title: 'What is happening?',
            text: explanation,
          ),
        ],
      ),
    );
  }
}

class _InfoCard extends StatelessWidget {
  final String title;
  final String text;

  const _InfoCard({
    required this.title,
    required this.text,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: const Color(0xFFE2E6EC),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 38,
                height: 38,
                decoration: BoxDecoration(
                  color: const Color(0xFFE5F7ED),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: const Icon(
                  Icons.lightbulb_rounded,
                  color: Color(0xFF20A464),
                ),
              ),
              const SizedBox(width: 11),
              Text(
                title,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Text(
            text,
            style: const TextStyle(
              fontSize: 13,
              height: 1.55,
              color: Color(0xFF555B65),
            ),
          ),
        ],
      ),
    );
  }
}

class _SliderCard extends StatelessWidget {
  final String title;
  final String valueText;
  final double value;
  final double min;
  final double max;
  final ValueChanged<double> onChanged;

  const _SliderCard({
    required this.title,
    required this.valueText,
    required this.value,
    required this.min,
    required this.max,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.fromLTRB(16, 13, 16, 9),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: const Color(0xFFE2E6EC),
        ),
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                title,
                style: const TextStyle(
                  fontWeight: FontWeight.bold,
                ),
              ),
              Text(
                valueText,
                style: const TextStyle(
                  color: Color(0xFF20A464),
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
          Slider(
            value: value,
            min: min,
            max: max,
            onChanged: onChanged,
            activeColor: const Color(0xFF20A464),
          ),
        ],
      ),
    );
  }
}

class _SwitchCard extends StatelessWidget {
  final String title;
  final bool value;
  final ValueChanged<bool> onChanged;

  const _SwitchCard({
    required this.title,
    required this.value,
    required this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: const Color(0xFFE2E6EC),
        ),
      ),
      child: Row(
        children: [
          Expanded(
            child: Text(
              title,
              style: const TextStyle(
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          Switch(
            value: value,
            onChanged: onChanged,
            activeColor: const Color(0xFF20A464),
          ),
        ],
      ),
    );
  }
}

/* ============================================================
   1. CELL EXPLORER
   ============================================================ */

class CellExplorerLab extends StatefulWidget {
  const CellExplorerLab({super.key});

  @override
  State<CellExplorerLab> createState() => _CellExplorerLabState();
}

class _CellExplorerLabState extends State<CellExplorerLab> {
  double zoom = 1.0;
  bool showNucleus = true;
  bool showMembrane = true;
  bool showOrganelles = true;

  @override
  Widget build(BuildContext context) {
    return BiologyLabPage(
      title: 'Cell Explorer',
      subtitle: 'Explore the structure of a living cell',
      simulation: CustomPaint(
        painter: CellPainter(
          zoom: zoom,
          showNucleus: showNucleus,
          showMembrane: showMembrane,
          showOrganelles: showOrganelles,
        ),
      ),
      controls: [
        _SliderCard(
          title: 'Microscope Zoom',
          valueText: '${zoom.toStringAsFixed(1)}×',
          value: zoom,
          min: 0.7,
          max: 1.6,
          onChanged: (v) => setState(() => zoom = v),
        ),
        const SizedBox(height: 10),
        _SwitchCard(
          title: 'Show Nucleus',
          value: showNucleus,
          onChanged: (v) => setState(() => showNucleus = v),
        ),
        const SizedBox(height: 10),
        _SwitchCard(
          title: 'Show Cell Membrane',
          value: showMembrane,
          onChanged: (v) => setState(() => showMembrane = v),
        ),
        const SizedBox(height: 10),
        _SwitchCard(
          title: 'Show Organelles',
          value: showOrganelles,
          onChanged: (v) => setState(() => showOrganelles = v),
        ),
      ],
      explanation:
          'A cell is the basic structural and functional unit of life. '
          'The nucleus contains genetic material. The cell membrane controls '
          'movement of substances into and out of the cell. Organelles such '
          'as mitochondria and ribosomes perform specialised functions.',
    );
  }
}

class CellPainter extends CustomPainter {
  final double zoom;
  final bool showNucleus;
  final bool showMembrane;
  final bool showOrganelles;

  CellPainter({
    required this.zoom,
    required this.showNucleus,
    required this.showMembrane,
    required this.showOrganelles,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);

    final cellWidth = size.width * 0.64 * zoom;
    final cellHeight = size.height * 0.62 * zoom;

    final cellRect = Rect.fromCenter(
      center: center,
      width: cellWidth,
      height: cellHeight,
    );

    if (showMembrane) {
      canvas.drawOval(
        cellRect,
        Paint()
          ..color = const Color(0xFFD9F3E5)
          ..style = PaintingStyle.fill,
      );

      canvas.drawOval(
        cellRect,
        Paint()
          ..color = const Color(0xFF20A464)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 4,
      );
    }

    if (showOrganelles) {
      final mitochondria = [
        Offset(center.dx - 90, center.dy - 60),
        Offset(center.dx + 80, center.dy - 50),
        Offset(center.dx - 100, center.dy + 65),
        Offset(center.dx + 95, center.dy + 65),
      ];

      for (final p in mitochondria) {
        canvas.drawOval(
          Rect.fromCenter(
            center: p,
            width: 48,
            height: 25,
          ),
          Paint()..color = const Color(0xFFE98B61),
        );

        canvas.drawLine(
          Offset(p.dx - 15, p.dy),
          Offset(p.dx - 4, p.dy - 7),
          Paint()
            ..color = Colors.white
            ..strokeWidth = 2,
        );

        canvas.drawLine(
          Offset(p.dx - 2, p.dy + 6),
          Offset(p.dx + 9, p.dy - 5),
          Paint()
            ..color = Colors.white
            ..strokeWidth = 2,
        );
      }

      final ribosomes = [
        Offset(center.dx - 40, center.dy - 105),
        Offset(center.dx + 40, center.dy + 105),
        Offset(center.dx + 115, center.dy + 5),
        Offset(center.dx - 120, center.dy - 5),
      ];

      for (final p in ribosomes) {
        canvas.drawCircle(
          p,
          5,
          Paint()..color = const Color(0xFF8A67C7),
        );
      }
    }

    if (showNucleus) {
      canvas.drawCircle(
        center,
        58,
        Paint()..color = const Color(0xFF9C83D5),
      );

      canvas.drawCircle(
        center,
        58,
        Paint()
          ..color = const Color(0xFF6546A5)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 3,
      );

      canvas.drawCircle(
        Offset(center.dx - 12, center.dy - 7),
        11,
        Paint()..color = const Color(0xFF594096),
      );
    }

    _label(
      canvas,
      'Nucleus',
      Offset(center.dx + 68, center.dy - 90),
    );

    _label(
      canvas,
      'Cell',
      Offset(center.dx - 20, center.dy + cellHeight / 2 + 12),
    );
  }

  void _label(Canvas canvas, String text, Offset position) {
    final painter = TextPainter(
      text: TextSpan(
        text: text,
        style: const TextStyle(
          color: Color(0xFF444951),
          fontSize: 12,
          fontWeight: FontWeight.bold,
        ),
      ),
      textDirection: TextDirection.ltr,
    );

    painter.layout();
    painter.paint(canvas, position);
  }

  @override
  bool shouldRepaint(covariant CellPainter oldDelegate) => true;
}

/* ============================================================
   2. LIFE PROCESSES
   ============================================================ */

class LifeProcessesLab extends StatefulWidget {
  const LifeProcessesLab({super.key});

  @override
  State<LifeProcessesLab> createState() => _LifeProcessesLabState();
}

class _LifeProcessesLabState extends State<LifeProcessesLab> {
  double food = 50;
  double water = 50;
  double oxygen = 50;

  @override
  Widget build(BuildContext context) {
    final lifeScore = ((food + water + oxygen) / 3).round();

    return BiologyLabPage(
      title: 'Life Processes Lab',
      subtitle: 'Balance the resources required by a living organism',
      simulation: CustomPaint(
        painter: LifeProcessesPainter(
          food: food,
          water: water,
          oxygen: oxygen,
        ),
      ),
      controls: [
        _SliderCard(
          title: 'Nutrients',
          valueText: '${food.round()}%',
          value: food,
          min: 0,
          max: 100,
          onChanged: (v) => setState(() => food = v),
        ),
        const SizedBox(height: 10),
        _SliderCard(
          title: 'Water',
          valueText: '${water.round()}%',
          value: water,
          min: 0,
          max: 100,
          onChanged: (v) => setState(() => water = v),
        ),
        const SizedBox(height: 10),
        _SliderCard(
          title: 'Oxygen',
          valueText: '${oxygen.round()}%',
          value: oxygen,
          min: 0,
          max: 100,
          onChanged: (v) => setState(() => oxygen = v),
        ),
        const SizedBox(height: 10),
        _InfoCard(
          title: 'Life Support Level: $lifeScore%',
          text:
              'Living organisms require nutrition, respiration, transport '
              'and excretion to maintain life. Try changing the resources '
              'and observe how the organism responds.',
        ),
      ],
      explanation:
          'Life processes are essential activities that keep organisms alive. '
          'Nutrition provides materials and energy, respiration releases usable '
          'energy, transportation distributes materials, and excretion removes '
          'waste products.',
    );
  }
}

class LifeProcessesPainter extends CustomPainter {
  final double food;
  final double water;
  final double oxygen;

  LifeProcessesPainter({
    required this.food,
    required this.water,
    required this.oxygen,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);

    canvas.drawCircle(
      center,
      80,
      Paint()..color = const Color(0xFFE6F5EA),
    );

    canvas.drawCircle(
      center,
      80,
      Paint()
        ..color = const Color(0xFF20A464)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3,
    );

    canvas.drawCircle(
      Offset(center.dx, center.dy - 115),
      36,
      Paint()..color = const Color(0xFFBFE8CE),
    );

    canvas.drawLine(
      Offset(center.dx, center.dy - 79),
      Offset(center.dx, center.dy + 75),
      Paint()
        ..color = const Color(0xFF20A464)
        ..strokeWidth = 6,
    );

    final leftArm = Offset(center.dx - 65, center.dy - 5);
    final rightArm = Offset(center.dx + 65, center.dy - 5);

    canvas.drawLine(
      Offset(center.dx - 25, center.dy - 20),
      leftArm,
      Paint()
        ..color = const Color(0xFF20A464)
        ..strokeWidth = 6,
    );

    canvas.drawLine(
      Offset(center.dx + 25, center.dy - 20),
      rightArm,
      Paint()
        ..color = const Color(0xFF20A464)
        ..strokeWidth = 6,
    );

    _drawBar(
      canvas,
      Offset(35, 30),
      'Nutrition',
      food,
      const Color(0xFFE98B61),
    );

    _drawBar(
      canvas,
      Offset(35, 75),
      'Water',
      water,
      const Color(0xFF5597D8),
    );

    _drawBar(
      canvas,
      Offset(35, 120),
      'Oxygen',
      oxygen,
      const Color(0xFF9C83D5),
    );
  }

  void _drawBar(
    Canvas canvas,
    Offset position,
    String label,
    double value,
    Color color,
  ) {
    final text = TextPainter(
      text: TextSpan(
        text: label,
        style: const TextStyle(
          fontSize: 11,
          color: Color(0xFF4B5059),
        ),
      ),
      textDirection: TextDirection.ltr,
    );

    text.layout();
    text.paint(canvas, position);

    final rect = Rect.fromLTWH(
      position.dx,
      position.dy + 17,
      150,
      8,
    );

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        rect,
        const Radius.circular(8),
      ),
      Paint()..color = const Color(0xFFE5E8ED),
    );

    canvas.drawRRect(
      RRect.fromRectAndRadius(
        Rect.fromLTWH(
          position.dx,
          position.dy + 17,
          150 * value / 100,
          8,
        ),
        const Radius.circular(8),
      ),
      Paint()..color = color,
    );
  }

  @override
  bool shouldRepaint(covariant LifeProcessesPainter oldDelegate) => true;
}

/* ============================================================
   3. RESPIRATION
   ============================================================ */

class RespirationLab extends StatefulWidget {
  const RespirationLab({super.key});

  @override
  State<RespirationLab> createState() => _RespirationLabState();
}

class _RespirationLabState extends State<RespirationLab>
    with SingleTickerProviderStateMixin {
  double activity = 40;
  bool running = true;

  late AnimationController controller;

  @override
  void initState() {
    super.initState();

    controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 2),
    );

    if (running) {
      controller.repeat();
    }
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  void toggleRunning() {
    setState(() {
      running = !running;

      if (running) {
        controller.repeat();
      } else {
        controller.stop();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    final breaths = 8 + (activity / 10).round();

    return BiologyLabPage(
      title: 'Human Respiration Lab',
      subtitle: 'Observe breathing as activity level changes',
      simulation: AnimatedBuilder(
        animation: controller,
        builder: (_, __) {
          return CustomPaint(
            painter: RespirationPainter(
              animation: controller.value,
              activity: activity,
            ),
          );
        },
      ),
      controls: [
        _SliderCard(
          title: 'Physical Activity',
          valueText: '${activity.round()}%',
          value: activity,
          min: 0,
          max: 100,
          onChanged: (v) => setState(() => activity = v),
        ),
        const SizedBox(height: 10),
        _SwitchCard(
          title: 'Start Breathing Animation',
          value: running,
          onChanged: (_) => toggleRunning(),
        ),
        const SizedBox(height: 10),
        _InfoCard(
          title: 'Breathing Rate: $breaths breaths/min',
          text:
              'During physical activity, muscles require more energy. '
              'The body increases breathing rate so more oxygen can reach '
              'cells and carbon dioxide can be removed more quickly.',
        ),
      ],
      explanation:
          'During inhalation, the diaphragm contracts and moves downward, '
          'increasing the volume of the chest cavity. During exhalation, it '
          'relaxes and moves upward. Gas exchange occurs in the alveoli.',
    );
  }
}

class RespirationPainter extends CustomPainter {
  final double animation;
  final double activity;

  RespirationPainter({
    required this.animation,
    required this.activity,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2 + 10);

    final breathing = math.sin(animation * math.pi * 2);
    final scale = 1 + breathing * (0.05 + activity / 1000);

    canvas.drawCircle(
      center.translate(-55, 10),
      72 * scale,
      Paint()..color = const Color(0xFFF4A6A6),
    );

    canvas.drawCircle(
      center.translate(55, 10),
      72 * scale,
      Paint()..color = const Color(0xFFF4A6A6),
    );

    canvas.drawLine(
      Offset(center.dx, center.dy - 115),
      Offset(center.dx, center.dy - 35),
      Paint()
        ..color = const Color(0xFF777E89)
        ..strokeWidth = 13,
    );

    final oxygenColor = const Color(0xFF69A8E8);

    for (int i = 0; i < 8; i++) {
      final x = 40 + i * 45.0;
      final phase = (animation + i * 0.09) % 1;

      final y = 270 - phase * 170;

      canvas.drawCircle(
        Offset(x, y),
        5,
        Paint()..color = oxygenColor,
      );
    }

    final painter = TextPainter(
      text: TextSpan(
        text: 'O₂ enters',
        style: const TextStyle(
          color: Color(0xFF4D79A8),
          fontWeight: FontWeight.bold,
        ),
      ),
      textDirection: TextDirection.ltr,
    );

    painter.layout();
    painter.paint(canvas, const Offset(30, 30));
  }

  @override
  bool shouldRepaint(covariant RespirationPainter oldDelegate) => true;
}

/* ============================================================
   4. CIRCULATION
   ============================================================ */

class CirculationLab extends StatefulWidget {
  const CirculationLab({super.key});

  @override
  State<CirculationLab> createState() => _CirculationLabState();
}

class _CirculationLabState extends State<CirculationLab>
    with SingleTickerProviderStateMixin {
  double heartRate = 72;
  bool running = true;

  late AnimationController controller;

  @override
  void initState() {
    super.initState();

    controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    );

    if (running) {
      controller.repeat();
    }
  }

  @override
  void dispose() {
    controller.dispose();
    super.dispose();
  }

  void toggle() {
    setState(() {
      running = !running;

      if (running) {
        controller.repeat();
      } else {
        controller.stop();
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return BiologyLabPage(
      title: 'Human Circulation Lab',
      subtitle: 'Explore blood flow through the heart and body',
      simulation: AnimatedBuilder(
        animation: controller,
        builder: (_, __) {
          return CustomPaint(
            painter: CirculationPainter(
              animation: controller.value,
              heartRate: heartRate,
            ),
          );
        },
      ),
      controls: [
        _SliderCard(
          title: 'Heart Rate',
          valueText: '${heartRate.round()} BPM',
          value: heartRate,
          min: 50,
          max: 150,
          onChanged: (v) => setState(() => heartRate = v),
        ),
        const SizedBox(height: 10),
        _SwitchCard(
          title: 'Blood Flow Animation',
          value: running,
          onChanged: (_) => toggle(),
        ),
        const SizedBox(height: 10),
        _InfoCard(
          title: 'Heart Rate',
          text:
              'The heart pumps blood around the body. Blood transports oxygen, '
              'nutrients, hormones and waste materials. Exercise generally '
              'increases heart rate because muscles need more oxygen.',
        ),
      ],
      explanation:
          'The human heart has four chambers. The right side sends deoxygenated '
          'blood to the lungs, while the left side pumps oxygenated blood to the '
          'rest of the body.',
    );
  }
}

class CirculationPainter extends CustomPainter {
  final double animation;
  final double heartRate;

  CirculationPainter({
    required this.animation,
    required this.heartRate,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final center = Offset(size.width / 2, size.height / 2);

    final heart = Path()
      ..moveTo(center.dx, center.dy + 70)
      ..cubicTo(
        center.dx - 105,
        center.dy - 10,
        center.dx - 60,
        center.dy - 85,
        center.dx,
        center.dy - 30,
      )
      ..cubicTo(
        center.dx + 60,
        center.dy - 85,
        center.dx + 105,
        center.dy - 10,
        center.dx,
        center.dy + 70,
      )
      ..close();

    canvas.drawPath(
      heart,
      Paint()..color = const Color(0xFFE66A6A),
    );

    canvas.drawPath(
      heart,
      Paint()
        ..color = const Color(0xFFB94545)
        ..style = PaintingStyle.stroke
        ..strokeWidth = 3,
    );

    final route = [
      Offset(center.dx, center.dy - 20),
      Offset(center.dx - 130, center.dy - 20),
      Offset(center.dx - 150, center.dy - 100),
      Offset(center.dx + 150, center.dy - 100),
      Offset(center.dx + 130, center.dy - 20),
      Offset(center.dx, center.dy - 20),
    ];

    final pathPaint = Paint()
      ..color = const Color(0xFFDA7272)
      ..style = PaintingStyle.stroke
      ..strokeWidth = 8;

    final path = Path()..moveTo(route.first.dx, route.first.dy);

    for (int i = 1; i < route.length; i++) {
      path.lineTo(route[i].dx, route[i].dy);
    }

    canvas.drawPath(path, pathPaint);

    final double speed = (heartRate / 72).clamp(0.5, 2.0).toDouble();
    final double position = (animation * speed) % 1;

    final double routePosition = position * (route.length - 1);
    final int index = routePosition.floor().clamp(
          0,
          route.length - 2,
        );

    final double local = routePosition - index;

    final p1 = route[index];
    final p2 = route[index + 1];

    final particle = Offset(
      p1.dx + (p2.dx - p1.dx) * local,
      p1.dy + (p2.dy - p1.dy) * local,
    );

    canvas.drawCircle(
      particle,
      10,
      Paint()..color = const Color(0xFF69A8E8),
    );

    _label(
      canvas,
      'Heart',
      Offset(center.dx - 18, center.dy + 85),
    );

    _label(
      canvas,
      'Blood vessels',
      Offset(center.dx - 48, center.dy - 130),
    );
  }

  void _label(Canvas canvas, String text, Offset position) {
    final painter = TextPainter(
      text: TextSpan(
        text: text,
        style: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          color: Color(0xFF505761),
        ),
      ),
      textDirection: TextDirection.ltr,
    );

    painter.layout();
    painter.paint(canvas, position);
  }

  @override
  bool shouldRepaint(covariant CirculationPainter oldDelegate) => true;
}

/* ============================================================
   5. NERVOUS SYSTEM
   ============================================================ */

class NervousSystemLab extends StatefulWidget {
  const NervousSystemLab({super.key});

  @override
  State<NervousSystemLab> createState() => _NervousSystemLabState();
}

class _NervousSystemLabState extends State<NervousSystemLab> {
  double stimulus = 50;
  double readiness = 50;
  bool reflex = true;

  @override
  Widget build(BuildContext context) {
    final response = reflex
        ? (100 - stimulus * 0.15)
        : (100 - stimulus * 0.08 + readiness * 0.1);

    return BiologyLabPage(
      title: 'Nervous System Explorer',
      subtitle: 'See how signals travel through neurons',
      simulation: CustomPaint(
        painter: NervousPainter(
          stimulus: stimulus,
          reflex: reflex,
        ),
      ),
      controls: [
        _SliderCard(
          title: 'Stimulus Strength',
          valueText: '${stimulus.round()}%',
          value: stimulus,
          min: 0,
          max: 100,
          onChanged: (v) => setState(() => stimulus = v),
        ),
        const SizedBox(height: 10),
        _SliderCard(
          title: 'Alertness',
          valueText: '${readiness.round()}%',
          value: readiness,
          min: 0,
          max: 100,
          onChanged: (v) => setState(() => readiness = v),
        ),
        const SizedBox(height: 10),
        _SwitchCard(
          title: 'Reflex Action',
          value: reflex,
          onChanged: (v) => setState(() => reflex = v),
        ),
        const SizedBox(height: 10),
        _InfoCard(
          title: 'Response Time: ${response.clamp(5, 100).round()} ms',
          text:
              'A reflex action is a rapid automatic response to a stimulus. '
              'Sensory neurons carry signals towards the central nervous '
              'system and motor neurons carry commands to muscles.',
        ),
      ],
      explanation:
          'The nervous system coordinates body activities. Neurons receive '
          'and transmit electrical signals. Reflex actions provide rapid '
          'responses that can protect the body from harm.',
    );
  }
}

class NervousPainter extends CustomPainter {
  final double stimulus;
  final bool reflex;

  NervousPainter({
    required this.stimulus,
    required this.reflex,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final y = size.height / 2;

    final points = <Offset>[
      Offset(50, y),
      Offset(130, y),
      Offset(210, y),
      Offset(290, y),
      Offset(370, y),
      Offset(450, y),
    ];

    for (int i = 0; i < points.length - 1; i++) {
      canvas.drawLine(
        points[i],
        points[i + 1],
        Paint()
          ..color = const Color(0xFF8B70C8)
          ..strokeWidth = 4,
      );
    }

    for (int i = 0; i < points.length; i++) {
      canvas.drawCircle(
        points[i],
        20,
        Paint()..color = const Color(0xFFDCCFF3),
      );

      canvas.drawCircle(
        points[i],
        20,
        Paint()
          ..color = const Color(0xFF7654AF)
          ..style = PaintingStyle.stroke
          ..strokeWidth = 2,
      );
    }

    final double speed = reflex ? 2.2 : 1.0;
    final double t = ((stimulus / 100) * speed) % 1;

    final particleX = 50 + t * 400;

    canvas.drawCircle(
      Offset(particleX, y),
      9,
      Paint()..color = const Color(0xFFFFA726),
    );

    _text(
      canvas,
      'Stimulus',
      Offset(30, y + 40),
    );

    _text(
      canvas,
      'Brain / spinal cord',
      Offset(175, y - 65),
    );

    _text(
      canvas,
      'Response',
      Offset(410, y + 40),
    );
  }

  void _text(Canvas canvas, String text, Offset position) {
    final painter = TextPainter(
      text: TextSpan(
        text: text,
        style: const TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.bold,
          color: Color(0xFF555B65),
        ),
      ),
      textDirection: TextDirection.ltr,
    );

    painter.layout();
    painter.paint(canvas, position);
  }

  @override
  bool shouldRepaint(covariant NervousPainter oldDelegate) => true;
}

/* ============================================================
   6. PLANT CONTROL & COORDINATION
   ============================================================ */

class PlantCoordinationLab extends StatefulWidget {
  const PlantCoordinationLab({super.key});

  @override
  State<PlantCoordinationLab> createState() =>
      _PlantCoordinationLabState();
}

class _PlantCoordinationLabState extends State<PlantCoordinationLab> {
  double lightDirection = 50;
  double auxin = 50;
  bool phototropism = true;

  @override
  Widget build(BuildContext context) {
    return BiologyLabPage(
      title: 'Plant Control & Coordination',
      subtitle: 'Investigate phototropism and plant hormones',
      simulation: CustomPaint(
        painter: PlantCoordinationPainter(
          lightDirection: lightDirection,
          auxin: auxin,
          phototropism: phototropism,
        ),
      ),
      controls: [
        _SliderCard(
          title: 'Light Direction',
          valueText: '${lightDirection.round()}°',
          value: lightDirection,
          min: 0,
          max: 100,
          onChanged: (v) => setState(() => lightDirection = v),
        ),
        const SizedBox(height: 10),
        _SliderCard(
          title: 'Auxin Level',
          valueText: '${auxin.round()}%',
          value: auxin,
          min: 0,
          max: 100,
          onChanged: (v) => setState(() => auxin = v),
        ),
        const SizedBox(height: 10),
        _SwitchCard(
          title: 'Phototropism',
          value: phototropism,
          onChanged: (v) => setState(() => phototropism = v),
        ),
      ],
      explanation:
          'Phototropism is the growth of a plant part in response to light. '
          'Auxin is a plant hormone involved in growth. Unequal distribution '
          'of auxin can cause the shoot to bend towards light.',
    );
  }
}

class PlantCoordinationPainter extends CustomPainter {
  final double lightDirection;
  final double auxin;
  final bool phototropism;

  PlantCoordinationPainter({
    required this.lightDirection,
    required this.auxin,
    required this.phototropism,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final groundY = size.height - 40;
    final x = size.width / 2;

    canvas.drawRect(
      Rect.fromLTWH(
        0,
        groundY,
        size.width,
        40,
      ),
      Paint()..color = const Color(0xFFDDEFD9),
    );

    final bend = phototropism
        ? (lightDirection - 50) / 35
        : 0.0;

    final stem = Path()
      ..moveTo(x, groundY)
      ..quadraticBezierTo(
        x + bend * 55,
        groundY - 100,
        x + bend * 90,
        groundY - 220,
      );

    canvas.drawPath(
      stem,
      Paint()
        ..color = const Color(0xFF4F9A5A)
        ..strokeWidth = 9
        ..style = PaintingStyle.stroke,
    );

    for (int i = 0; i < 5; i++) {
      final yy = groundY - 45 - i * 35.0;
      final xx = x + bend * (i * 17);

      canvas.drawOval(
        Rect.fromCenter(
          center: Offset(xx - 25, yy),
          width: 50,
          height: 22,
        ),
        Paint()..color = const Color(0xFF70B96C),
      );

      canvas.drawOval(
        Rect.fromCenter(
          center: Offset(xx + 25, yy - 4),
          width: 50,
          height: 22,
        ),
        Paint()..color = const Color(0xFF70B96C),
      );
    }

    final lightX = 30 + lightDirection / 100 * 120;

    for (int i = 0; i < 5; i++) {
      canvas.drawLine(
        Offset(lightX + i * 18, 50 + i * 15),
        Offset(
          x + bend * 70,
          70 + i * 30,
        ),
        Paint()
          ..color = const Color(0xFFFFC857)
          ..strokeWidth = 2,
      );
    }

    final p = TextPainter(
      text: TextSpan(
        text: 'Auxin: ${auxin.round()}%',
        style: const TextStyle(
          fontSize: 12,
          fontWeight: FontWeight.bold,
          color: Color(0xFF4B525A),
        ),
      ),
      textDirection: TextDirection.ltr,
    );

    p.layout();
    p.paint(canvas, const Offset(20, 20));
  }

  @override
  bool shouldRepaint(covariant PlantCoordinationPainter oldDelegate) => true;
}

/* ============================================================
   7. REPRODUCTION
   ============================================================ */

class ReproductionLab extends StatefulWidget {
  const ReproductionLab({super.key});

  @override
  State<ReproductionLab> createState() => _ReproductionLabState();
}

class _ReproductionLabState extends State<ReproductionLab> {
  double fertilisation = 50;
  bool sexual = true;
  bool showStages = true;

  @override
  Widget build(BuildContext context) {
    return BiologyLabPage(
      title: 'Reproduction Explorer',
      subtitle: 'Explore the stages involved in reproduction',
      simulation: CustomPaint(
        painter: ReproductionPainter(
          fertilisation: fertilisation,
          sexual: sexual,
          showStages: showStages,
        ),
      ),
      controls: [
        _SliderCard(
          title: 'Fertilisation Probability',
          valueText: '${fertilisation.round()}%',
          value: fertilisation,
          min: 0,
          max: 100,
          onChanged: (v) => setState(() => fertilisation = v),
        ),
        const SizedBox(height: 10),
        _SwitchCard(
          title: 'Sexual Reproduction',
          value: sexual,
          onChanged: (v) => setState(() => sexual = v),
        ),
        const SizedBox(height: 10),
        _SwitchCard(
          title: 'Show Development Stages',
          value: showStages,
          onChanged: (v) => setState(() => showStages = v),
        ),
      ],
      explanation:
          'Reproduction produces new individuals. In sexual reproduction, '
          'male and female gametes fuse during fertilisation. The resulting '
          'zygote develops through successive stages into a new organism.',
    );
  }
}

class ReproductionPainter extends CustomPainter {
  final double fertilisation;
  final bool sexual;
  final bool showStages;

  ReproductionPainter({
    required this.fertilisation,
    required this.sexual,
    required this.showStages,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final y = size.height / 2;

    final colors = sexual
        ? const [
            Color(0xFF69A8E8),
            Color(0xFF9C83D5),
            Color(0xFFF1A06B),
            Color(0xFF6DBB7B),
          ]
        : const [
            Color(0xFF6DBB7B),
            Color(0xFF78C589),
            Color(0xFF83CF95),
            Color(0xFF8ED8A0),
          ];

    for (int i = 0; i < 4; i++) {
      final x = 70 + i * 120.0;

      canvas.drawCircle(
        Offset(x, y),
        38 + fertilisation / 12,
        Paint()..color = colors[i],
      );

      if (showStages) {
        _label(
          canvas,
          i == 0
              ? 'Gamete'
              : i == 1
                  ? 'Fusion'
                  : i == 2
                      ? 'Zygote'
                      : 'Growth',
          Offset(x - 25, y + 50),
        );
      }

      if (i < 3) {
        canvas.drawLine(
          Offset(x + 40, y),
          Offset(x + 80, y),
          Paint()
            ..color = const Color(0xFF8A9099)
            ..strokeWidth = 3,
        );
      }
    }

    final value = fertilisation.round();

    _label(
      canvas,
      'Fertilisation: $value%',
      const Offset(20, 20),
    );
  }

  void _label(Canvas canvas, String text, Offset position) {
    final painter = TextPainter(
      text: TextSpan(
        text: text,
        style: const TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.bold,
          color: Color(0xFF4C535C),
        ),
      ),
      textDirection: TextDirection.ltr,
    );

    painter.layout();
    painter.paint(canvas, position);
  }

  @override
  bool shouldRepaint(covariant ReproductionPainter oldDelegate) => true;
}

/* ============================================================
   8. HEREDITY & EVOLUTION
   ============================================================ */

class HeredityEvolutionLab extends StatefulWidget {
  const HeredityEvolutionLab({super.key});

  @override
  State<HeredityEvolutionLab> createState() =>
      _HeredityEvolutionLabState();
}

class _HeredityEvolutionLabState extends State<HeredityEvolutionLab> {
  double dominant = 70;
  double mutation = 20;
  bool naturalSelection = true;

  @override
  Widget build(BuildContext context) {
    final recessive = 100 - dominant;

    return BiologyLabPage(
      title: 'Heredity & Evolution Lab',
      subtitle: 'Experiment with traits and natural selection',
      simulation: CustomPaint(
        painter: HeredityPainter(
          dominant: dominant,
          mutation: mutation,
          naturalSelection: naturalSelection,
        ),
      ),
      controls: [
        _SliderCard(
          title: 'Dominant Trait',
          valueText: '${dominant.round()}%',
          value: dominant,
          min: 0,
          max: 100,
          onChanged: (v) => setState(() => dominant = v),
        ),
        const SizedBox(height: 10),
        _SliderCard(
          title: 'Mutation Rate',
          valueText: '${mutation.round()}%',
          value: mutation,
          min: 0,
          max: 100,
          onChanged: (v) => setState(() => mutation = v),
        ),
        const SizedBox(height: 10),
        _SwitchCard(
          title: 'Natural Selection',
          value: naturalSelection,
          onChanged: (v) => setState(() => naturalSelection = v),
        ),
        const SizedBox(height: 10),
        _InfoCard(
          title: 'Recessive Trait: ${recessive.round()}%',
          text:
              'Heredity is the transmission of characteristics from parents '
              'to offspring. Genetic variation can arise through mutation '
              'and recombination. Natural selection can change the frequency '
              'of traits over generations.',
        ),
      ],
      explanation:
          'Genes carry hereditary information. Different versions of genes '
          'are called alleles. Variation within a population provides the '
          'material upon which natural selection can act.',
    );
  }
}

class HeredityPainter extends CustomPainter {
  final double dominant;
  final double mutation;
  final bool naturalSelection;

  HeredityPainter({
    required this.dominant,
    required this.mutation,
    required this.naturalSelection,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final centerX = size.width / 2;

    final parentY = 70.0;
    final childY = 245.0;

    canvas.drawCircle(
      Offset(centerX - 95, parentY),
      38,
      Paint()..color = const Color(0xFF69A8E8),
    );

    canvas.drawCircle(
      Offset(centerX + 95, parentY),
      38,
      Paint()..color = const Color(0xFFF09C8D),
    );

    canvas.drawLine(
      Offset(centerX - 95, parentY + 40),
      Offset(centerX, childY - 45),
      Paint()
        ..color = const Color(0xFF8D929A)
        ..strokeWidth = 3,
    );

    canvas.drawLine(
      Offset(centerX + 95, parentY + 40),
      Offset(centerX, childY - 45),
      Paint()
        ..color = const Color(0xFF8D929A)
        ..strokeWidth = 3,
    );

    final mutationEffect = mutation * 0.15;
    final trait = naturalSelection
        ? (dominant + mutationEffect).clamp(5.0, 95.0)
        : dominant;

    canvas.drawCircle(
      Offset(centerX, childY),
      48,
      Paint()
        ..color = Color.lerp(
              const Color(0xFFF09C8D),
              const Color(0xFF69A8E8),
              trait / 100,
            ) ??
            const Color(0xFF9C83D5),
    );

    _label(
      canvas,
      'Parent A',
      Offset(centerX - 122, parentY + 48),
    );

    _label(
      canvas,
      'Parent B',
      Offset(centerX + 70, parentY + 48),
    );

    _label(
      canvas,
      'Offspring',
      Offset(centerX - 25, childY + 58),
    );

    _label(
      canvas,
      'Trait ${trait.round()}%',
      Offset(20, 20),
    );
  }

  void _label(Canvas canvas, String text, Offset position) {
    final painter = TextPainter(
      text: TextSpan(
        text: text,
        style: const TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.bold,
          color: Color(0xFF505761),
        ),
      ),
      textDirection: TextDirection.ltr,
    );

    painter.layout();
    painter.paint(canvas, position);
  }

  @override
  bool shouldRepaint(covariant HeredityPainter oldDelegate) => true;
}

/* ============================================================
   9. ECOSYSTEM EXPLORER
   ============================================================ */

class EcosystemLab extends StatefulWidget {
  const EcosystemLab({super.key});

  @override
  State<EcosystemLab> createState() => _EcosystemLabState();
}

class _EcosystemLabState extends State<EcosystemLab> {
  double plants = 60;
  double herbivores = 50;
  double carnivores = 30;
  double decomposers = 50;

  @override
  Widget build(BuildContext context) {
    return BiologyLabPage(
      title: 'Ecosystem Explorer',
      subtitle: 'Balance producers, consumers and decomposers',
      simulation: CustomPaint(
        painter: EcosystemPainter(
          plants: plants,
          herbivores: herbivores,
          carnivores: carnivores,
          decomposers: decomposers,
        ),
      ),
      controls: [
        _SliderCard(
          title: 'Plants / Producers',
          valueText: '${plants.round()}%',
          value: plants,
          min: 0,
          max: 100,
          onChanged: (v) => setState(() => plants = v),
        ),
        const SizedBox(height: 10),
        _SliderCard(
          title: 'Herbivores',
          valueText: '${herbivores.round()}%',
          value: herbivores,
          min: 0,
          max: 100,
          onChanged: (v) => setState(() => herbivores = v),
        ),
        const SizedBox(height: 10),
        _SliderCard(
          title: 'Carnivores',
          valueText: '${carnivores.round()}%',
          value: carnivores,
          min: 0,
          max: 100,
          onChanged: (v) => setState(() => carnivores = v),
        ),
        const SizedBox(height: 10),
        _SliderCard(
          title: 'Decomposers',
          valueText: '${decomposers.round()}%',
          value: decomposers,
          min: 0,
          max: 100,
          onChanged: (v) => setState(() => decomposers = v),
        ),
      ],
      explanation:
          'An ecosystem contains living organisms and their physical '
          'environment. Producers capture energy, consumers obtain energy '
          'by feeding on other organisms, and decomposers recycle nutrients.',
    );
  }
}

class EcosystemPainter extends CustomPainter {
  final double plants;
  final double herbivores;
  final double carnivores;
  final double decomposers;

  EcosystemPainter({
    required this.plants,
    required this.herbivores,
    required this.carnivores,
    required this.decomposers,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final colors = const [
      Color(0xFF63B96C),
      Color(0xFFF0B35B),
      Color(0xFFE97979),
      Color(0xFF9C83D5),
    ];

    final values = [
      plants,
      herbivores,
      carnivores,
      decomposers,
    ];

    final labels = [
      'Producers',
      'Herbivores',
      'Carnivores',
      'Decomposers',
    ];

    for (int i = 0; i < 4; i++) {
      final x = 75 + i * 120.0;
      final radius = 25 + values[i] * 0.30;

      canvas.drawCircle(
        Offset(x, size.height / 2),
        radius,
        Paint()..color = colors[i].withAlpha(56),
      );

      canvas.drawCircle(
        Offset(x, size.height / 2),
        radius,
        Paint()
          ..color = colors[i]
          ..style = PaintingStyle.stroke
          ..strokeWidth = 3,
      );

      final text = TextPainter(
        text: TextSpan(
          text: labels[i],
          style: const TextStyle(
            fontSize: 11,
            fontWeight: FontWeight.bold,
            color: Color(0xFF505761),
          ),
        ),
        textDirection: TextDirection.ltr,
      );

      text.layout();

      text.paint(
        canvas,
        Offset(
          x - text.width / 2,
          size.height / 2 + radius + 10,
        ),
      );

      if (i < 3) {
        canvas.drawLine(
          Offset(x + radius + 7, size.height / 2),
          Offset(
            x + 120 - radius - 7,
            size.height / 2,
          ),
          Paint()
            ..color = const Color(0xFF9A9FA7)
            ..strokeWidth = 3,
          );
      }
    }
  }

  @override
  bool shouldRepaint(covariant EcosystemPainter oldDelegate) => true;
}

/* ============================================================
   10. ENVIRONMENTAL MANAGEMENT
   ============================================================ */

class EnvironmentalManagementLab extends StatefulWidget {
  const EnvironmentalManagementLab({super.key});

  @override
  State<EnvironmentalManagementLab> createState() =>
      _EnvironmentalManagementLabState();
}

class _EnvironmentalManagementLabState
    extends State<EnvironmentalManagementLab> {
  double recycling = 50;
  double pollution = 50;
  double forest = 50;
  double renewableEnergy = 50;

  @override
  Widget build(BuildContext context) {
    final sustainability = (
      recycling +
          forest +
          renewableEnergy +
          (100 - pollution)
    ) /
        4;

    return BiologyLabPage(
      title: 'Environmental Management Lab',
      subtitle: 'Build a more sustainable environment',
      simulation: CustomPaint(
        painter: EnvironmentPainter(
          recycling: recycling,
          pollution: pollution,
          forest: forest,
          renewableEnergy: renewableEnergy,
        ),
      ),
      controls: [
        _SliderCard(
          title: 'Recycling',
          valueText: '${recycling.round()}%',
          value: recycling,
          min: 0,
          max: 100,
          onChanged: (v) => setState(() => recycling = v),
        ),
        const SizedBox(height: 10),
        _SliderCard(
          title: 'Pollution',
          valueText: '${pollution.round()}%',
          value: pollution,
          min: 0,
          max: 100,
          onChanged: (v) => setState(() => pollution = v),
        ),
        const SizedBox(height: 10),
        _SliderCard(
          title: 'Forest Cover',
          valueText: '${forest.round()}%',
          value: forest,
          min: 0,
          max: 100,
          onChanged: (v) => setState(() => forest = v),
        ),
        const SizedBox(height: 10),
        _SliderCard(
          title: 'Renewable Energy',
          valueText: '${renewableEnergy.round()}%',
          value: renewableEnergy,
          min: 0,
          max: 100,
          onChanged: (v) => setState(() => renewableEnergy = v),
        ),
        const SizedBox(height: 10),
        _InfoCard(
          title:
              'Sustainability: ${sustainability.clamp(0, 100).round()}%',
          text:
              'Sustainable development aims to meet present needs while '
              'protecting resources for future generations. Recycling, '
              'forest conservation, pollution reduction and renewable '
              'energy can improve environmental health.',
        ),
      ],
      explanation:
          'Environmental management involves protecting natural resources '
          'and reducing harmful human impacts. Responsible resource use, '
          'pollution control and conservation help maintain ecological balance.',
    );
  }
}

class EnvironmentPainter extends CustomPainter {
  final double recycling;
  final double pollution;
  final double forest;
  final double renewableEnergy;

  EnvironmentPainter({
    required this.recycling,
    required this.pollution,
    required this.forest,
    required this.renewableEnergy,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final groundY = size.height * 0.72;

    canvas.drawRect(
      Rect.fromLTWH(
        0,
        groundY,
        size.width,
        size.height - groundY,
      ),
      Paint()..color = const Color(0xFFDCEFD7),
    );

    final treeCount = 2 + (forest / 20).round();

    for (int i = 0; i < treeCount; i++) {
      final x = 35 + i * 55.0;
      final h = 70 + forest * 0.8;

      canvas.drawRect(
        Rect.fromLTWH(
          x,
          groundY - h,
          12,
          h,
        ),
        Paint()..color = const Color(0xFF8D674A),
      );

      canvas.drawCircle(
        Offset(x + 6, groundY - h),
        25,
        Paint()..color = const Color(0xFF62AA63),
      );
    }

    final pollutionOpacity =
        (pollution * 1.4).round().clamp(0, 255);

    for (int i = 0; i < 9; i++) {
      final x = 300 + i * 25.0;
      final y = 70 + (i % 3) * 30.0;

      canvas.drawCircle(
        Offset(x, y),
        12,
        Paint()..color = Colors.grey.withAlpha(pollutionOpacity),
      );
    }

    final solarX = size.width - 105;
    final solarY = groundY - 95;

    canvas.drawRect(
      Rect.fromLTWH(
        solarX,
        solarY,
        70,
        45,
      ),
      Paint()..color = const Color(0xFF5597D8),
    );

    canvas.drawLine(
      Offset(solarX + 23, solarY),
      Offset(solarX + 23, solarY + 45),
      Paint()
        ..color = Colors.white
        ..strokeWidth = 2,
    );

    canvas.drawLine(
      Offset(solarX + 47, solarY),
      Offset(solarX + 47, solarY + 45),
      Paint()
        ..color = Colors.white
        ..strokeWidth = 2,
    );

    final painter = TextPainter(
      text: TextSpan(
        text: 'Renewable energy ${renewableEnergy.round()}%',
        style: const TextStyle(
          fontSize: 11,
          fontWeight: FontWeight.bold,
          color: Color(0xFF4D5660),
        ),
      ),
      textDirection: TextDirection.ltr,
    );

    painter.layout();
    painter.paint(
      canvas,
      Offset(
        size.width - 170,
        groundY - 135,
      ),
    );

    final recyclePainter = TextPainter(
      text: TextSpan(
        text: '♻ ${recycling.round()}%',
        style: const TextStyle(
          fontSize: 18,
          fontWeight: FontWeight.bold,
          color: Color(0xFF20A464),
        ),
      ),
      textDirection: TextDirection.ltr,
    );

    recyclePainter.layout();
    recyclePainter.paint(
      canvas,
      const Offset(20, 20),
    );
  }

  @override
  bool shouldRepaint(covariant EnvironmentPainter oldDelegate) => true;
}