import 'dart:math' as math;

import 'package:flutter/material.dart';

import '../data/curriculum_data.dart';
import '../models/subject.dart';
import 'units_screen.dart';

class SubjectsScreen extends StatefulWidget {
  const SubjectsScreen({super.key});

  @override
  State<SubjectsScreen> createState() => _SubjectsScreenState();
}

class _SubjectsScreenState extends State<SubjectsScreen>
    with SingleTickerProviderStateMixin {
  // ============================================================
  // LEARNQUEST COLOR PALETTE
  // ============================================================

  static const Color lime = Color(0xFFDDDE68);
  static const Color lavender = Color(0xFFA5B2EB);
  static const Color orange = Color(0xFFDA935D);
  static const Color daemonette = Color(0xFF676386);
  static const Color blueSuede = Color(0xFF494C65);
  static const Color blackRock = Color(0xFF2B2D3B);

  late final AnimationController _backgroundController;

  List<Subject> get subjects => curriculumSubjects;

  @override
  void initState() {
    super.initState();

    _backgroundController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 10),
    )..repeat();
  }

  @override
  void dispose() {
    _backgroundController.dispose();
    super.dispose();
  }

  void _openSubject(Subject subject) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (_) => UnitsScreen(
          subject: subject,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF7F6F1),
      appBar: AppBar(
        backgroundColor: const Color(0xFFF7F6F1),
        surfaceTintColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          onPressed: () {
            Navigator.pop(context);
          },
          icon: const Icon(
            Icons.arrow_back_rounded,
            color: blackRock,
            size: 28,
          ),
        ),
        title: const Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              'LearnQuest',
              style: TextStyle(
                color: blackRock,
                fontSize: 20,
                fontWeight: FontWeight.w900,
              ),
            ),
            Text(
              'Class 10 • Tamil Nadu State Board',
              style: TextStyle(
                color: daemonette,
                fontSize: 11,
                fontWeight: FontWeight.w600,
              ),
            ),
          ],
        ),
        actions: [
          Container(
            width: 45,
            height: 45,
            margin: const EdgeInsets.only(right: 16),
            decoration: BoxDecoration(
              color: blackRock,
              borderRadius: BorderRadius.circular(15),
              boxShadow: [
                BoxShadow(
                  color: blackRock.withValues(alpha: 0.16),
                  blurRadius: 12,
                  offset: const Offset(0, 5),
                ),
              ],
            ),
            child: const Icon(
              Icons.menu_book_rounded,
              color: lime,
              size: 24,
            ),
          ),
        ],
      ),
      body: SafeArea(
        top: false,
        child: subjects.isEmpty
            ? const _EmptyCurriculum()
            : AnimatedBuilder(
                animation: _backgroundController,
                builder: (context, child) {
                  return Stack(
                    children: [
                      Positioned.fill(
                        child: IgnorePointer(
                          child: CustomPaint(
                            painter: _BackgroundPainter(
                              progress:
                                  _backgroundController.value,
                            ),
                          ),
                        ),
                      ),
                      child!,
                    ],
                  );
                },
                child: SingleChildScrollView(
                  physics: const BouncingScrollPhysics(),
                  padding: const EdgeInsets.fromLTRB(
                    18,
                    8,
                    18,
                    35,
                  ),
                  child: Column(
                    crossAxisAlignment:
                        CrossAxisAlignment.start,
                    children: [
                      const _HeroSection(),

                      const SizedBox(height: 25),

                      Row(
                        children: [
                          const Expanded(
                            child: Column(
                              crossAxisAlignment:
                                  CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Choose Your Adventure',
                                  style: TextStyle(
                                    color: blackRock,
                                    fontSize: 25,
                                    fontWeight: FontWeight.w900,
                                    letterSpacing: -0.7,
                                  ),
                                ),
                                SizedBox(height: 5),
                                Text(
                                  'Pick a subject and start exploring.',
                                  style: TextStyle(
                                    color: daemonette,
                                    fontSize: 13,
                                    fontWeight: FontWeight.w600,
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const _RotatingCompass(),
                        ],
                      ),

                      const SizedBox(height: 18),

                      LayoutBuilder(
                        builder: (context, constraints) {
                          final int columns =
                              constraints.maxWidth >= 900
                                  ? 3
                                  : 2;

                          return GridView.builder(
                            shrinkWrap: true,
                            physics:
                                const NeverScrollableScrollPhysics(),
                            itemCount: subjects.length,
                            gridDelegate:
                                SliverGridDelegateWithFixedCrossAxisCount(
                              crossAxisCount: columns,
                              crossAxisSpacing: 15,
                              mainAxisSpacing: 15,
                              childAspectRatio:
                                  constraints.maxWidth >= 900
                                      ? 1.02
                                      : 0.88,
                            ),
                            itemBuilder: (context, index) {
                              return _SubjectCard(
                                subject: subjects[index],
                                index: index,
                                onTap: () {
                                  _openSubject(
                                    subjects[index],
                                  );
                                },
                              );
                            },
                          );
                        },
                      ),

                      const SizedBox(height: 24),

                      const _LearningTip(),

                      const SizedBox(height: 18),

                      const _MotivationCard(),
                    ],
                  ),
                ),
              ),
      ),
      bottomNavigationBar: NavigationBar(
        height: 72,
        backgroundColor: Colors.white,
        surfaceTintColor: Colors.transparent,
        elevation: 8,
        selectedIndex: 1,
        indicatorColor: lime.withValues(alpha: 0.5),
        onDestinationSelected: (index) {
          if (index == 0) {
            Navigator.pop(context);
          }
        },
        destinations: const [
          NavigationDestination(
            icon: Icon(
              Icons.home_outlined,
              color: daemonette,
            ),
            selectedIcon: Icon(
              Icons.home_rounded,
              color: blackRock,
            ),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(
              Icons.menu_book_outlined,
              color: daemonette,
            ),
            selectedIcon: Icon(
              Icons.menu_book_rounded,
              color: blackRock,
            ),
            label: 'Learn',
          ),
          NavigationDestination(
            icon: Icon(
              Icons.games_outlined,
              color: daemonette,
            ),
            selectedIcon: Icon(
              Icons.games_rounded,
              color: blackRock,
            ),
            label: 'Games',
          ),
          NavigationDestination(
            icon: Icon(
              Icons.smart_toy_outlined,
              color: daemonette,
            ),
            selectedIcon: Icon(
              Icons.smart_toy_rounded,
              color: blackRock,
            ),
            label: 'AI',
          ),
          NavigationDestination(
            icon: Icon(
              Icons.person_outline_rounded,
              color: daemonette,
            ),
            selectedIcon: Icon(
              Icons.person_rounded,
              color: blackRock,
            ),
            label: 'Profile',
          ),
        ],
      ),
    );
  }
}

// ============================================================================
// BACKGROUND ANIMATION
// ============================================================================

class _BackgroundPainter extends CustomPainter {
  final double progress;

  _BackgroundPainter({
    required this.progress,
  });

  @override
  void paint(Canvas canvas, Size size) {
    final double wave =
        math.sin(progress * math.pi * 2);

    final Paint paint = Paint();

    paint.color =
        const Color(0xFFA5B2EB).withValues(alpha: 0.08);

    canvas.drawCircle(
      Offset(
        size.width * 0.92,
        size.height * 0.12 + wave * 12,
      ),
      120,
      paint,
    );

    paint.color =
        const Color(0xFFDDDE68).withValues(alpha: 0.07);

    canvas.drawCircle(
      Offset(
        size.width * 0.05,
        size.height * 0.42 - wave * 10,
      ),
      90,
      paint,
    );

    paint.color =
        const Color(0xFFDA935D).withValues(alpha: 0.06);

    canvas.drawCircle(
      Offset(
        size.width * 0.85,
        size.height * 0.78 + wave * 10,
      ),
      100,
      paint,
    );

    final List<Offset> dots = [
      Offset(size.width * 0.16, size.height * 0.18),
      Offset(size.width * 0.75, size.height * 0.27),
      Offset(size.width * 0.42, size.height * 0.56),
      Offset(size.width * 0.14, size.height * 0.78),
    ];

    final List<Color> colors = [
      const Color(0xFF2B2D3B),
      const Color(0xFFA5B2EB),
      const Color(0xFFDDDE68),
      const Color(0xFFDA935D),
    ];

    for (int i = 0; i < dots.length; i++) {
      final double movement = math.sin(
            progress * math.pi * 2 + i,
          ) *
          8;

      paint.color =
          colors[i].withValues(alpha: 0.15);

      canvas.drawCircle(
        Offset(
          dots[i].dx,
          dots[i].dy + movement,
        ),
        4 + i.toDouble(),
        paint,
      );
    }
  }

  @override
  bool shouldRepaint(
    covariant _BackgroundPainter oldDelegate,
  ) {
    return oldDelegate.progress != progress;
  }
}

// ============================================================================
// HERO SECTION
// ============================================================================

class _HeroSection extends StatefulWidget {
  const _HeroSection();

  @override
  State<_HeroSection> createState() => _HeroSectionState();
}

class _HeroSectionState extends State<_HeroSection>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 3),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final double movement =
            math.sin(
                  _controller.value * math.pi,
                ) *
                5;

        return Transform.translate(
          offset: Offset(0, movement),
          child: child,
        );
      },
      child: Container(
        width: double.infinity,
        constraints: const BoxConstraints(
          minHeight: 205,
        ),
        padding: const EdgeInsets.all(24),
        decoration: BoxDecoration(
          gradient: const LinearGradient(
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
            colors: [
              Color(0xFF2B2D3B),
              Color(0xFF494C65),
            ],
          ),
          borderRadius: BorderRadius.circular(30),
          boxShadow: [
            BoxShadow(
              color:
                  const Color(0xFF2B2D3B).withValues(
                alpha: 0.2,
              ),
              blurRadius: 25,
              offset: const Offset(0, 12),
            ),
          ],
        ),
        child: Stack(
          children: [
            Positioned(
              right: -25,
              top: -40,
              child: Container(
                width: 150,
                height: 150,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color:
                      const Color(0xFF676386)
                          .withValues(alpha: 0.35),
                ),
              ),
            ),
            Positioned(
              right: 20,
              bottom: -30,
              child: Container(
                width: 90,
                height: 90,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color:
                      const Color(0xFFDA935D)
                          .withValues(alpha: 0.18),
                ),
              ),
            ),
            Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 12,
                    vertical: 7,
                  ),
                  decoration: BoxDecoration(
                    color:
                        const Color(0xFFDDDE68)
                            .withValues(alpha: 0.15),
                    borderRadius:
                        BorderRadius.circular(30),
                  ),
                  child: const Row(
                    mainAxisSize: MainAxisSize.min,
                    children: [
                      Icon(
                        Icons.auto_awesome_rounded,
                        color: Color(0xFFDDDE68),
                        size: 16,
                      ),
                      SizedBox(width: 7),
                      Text(
                        'LEARNING ADVENTURE',
                        style: TextStyle(
                          color: Color(0xFFDDDE68),
                          fontSize: 10,
                          fontWeight: FontWeight.w900,
                          letterSpacing: 1,
                        ),
                      ),
                    ],
                  ),
                ),
                const SizedBox(height: 17),
                const Text(
                  'Explore. Learn.\nDiscover.',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 30,
                    height: 1.0,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                const SizedBox(height: 10),
                const SizedBox(
                  width: 480,
                  child: Text(
                    'Choose your subject and turn every lesson into an exciting learning journey.',
                    style: TextStyle(
                      color: Color(0xFFD8D8E4),
                      fontSize: 13,
                      height: 1.4,
                    ),
                  ),
                ),
                const SizedBox(height: 17),
                const Row(
                  children: [
                    _HeroBadge(
                      icon: Icons.menu_book_rounded,
                      text: 'Learn',
                      color: Color(0xFFA5B2EB),
                    ),
                    SizedBox(width: 8),
                    _HeroBadge(
                      icon: Icons.explore_rounded,
                      text: 'Explore',
                      color: Color(0xFFDDDE68),
                    ),
                    SizedBox(width: 8),
                    _HeroBadge(
                      icon: Icons.emoji_events_rounded,
                      text: 'Achieve',
                      color: Color(0xFFDA935D),
                    ),
                  ],
                ),
              ],
            ),
            const Positioned(
              right: 30,
              top: 55,
              child: _FloatingBook(),
            ),
          ],
        ),
      ),
    );
  }
}

// ============================================================================
// HERO BADGE
// ============================================================================

class _HeroBadge extends StatelessWidget {
  final IconData icon;
  final String text;
  final Color color;

  const _HeroBadge({
    required this.icon,
    required this.text,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 10,
        vertical: 7,
      ),
      decoration: BoxDecoration(
        color: Colors.white.withValues(alpha: 0.08),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Icon(
            icon,
            color: color,
            size: 14,
          ),
          const SizedBox(width: 5),
          Text(
            text,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 10,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================================================
// FLOATING BOOK
// ============================================================================

class _FloatingBook extends StatefulWidget {
  const _FloatingBook();

  @override
  State<_FloatingBook> createState() => _FloatingBookState();
}

class _FloatingBookState extends State<_FloatingBook>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2200),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final double y =
            math.sin(
                  _controller.value * math.pi,
                ) *
                10;

        return Transform.translate(
          offset: Offset(0, y),
          child: child,
        );
      },
      child: Container(
        width: 82,
        height: 82,
        decoration: BoxDecoration(
          color: const Color(0xFFA5B2EB),
          borderRadius: BorderRadius.circular(25),
          boxShadow: [
            BoxShadow(
              color:
                  const Color(0xFFA5B2EB)
                      .withValues(alpha: 0.35),
              blurRadius: 25,
              offset: const Offset(0, 10),
            ),
          ],
        ),
        child: const Icon(
          Icons.menu_book_rounded,
          color: Color(0xFF2B2D3B),
          size: 43,
        ),
      ),
    );
  }
}

// ============================================================================
// ROTATING COMPASS
// ============================================================================

class _RotatingCompass extends StatefulWidget {
  const _RotatingCompass();

  @override
  State<_RotatingCompass> createState() =>
      _RotatingCompassState();
}

class _RotatingCompassState
    extends State<_RotatingCompass>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 4),
    )..repeat();
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        return Transform.rotate(
          angle:
              _controller.value * math.pi * 2,
          child: child,
        );
      },
      child: Container(
        width: 52,
        height: 52,
        decoration: BoxDecoration(
          color: const Color(0xFFDDDE68),
          borderRadius: BorderRadius.circular(18),
        ),
        child: const Icon(
          Icons.explore_rounded,
          color: Color(0xFF2B2D3B),
          size: 28,
        ),
      ),
    );
  }
}

// ============================================================================
// SUBJECT CARD
// ============================================================================

class _SubjectCard extends StatefulWidget {
  final Subject subject;
  final int index;
  final VoidCallback onTap;

  const _SubjectCard({
    required this.subject,
    required this.index,
    required this.onTap,
  });

  @override
  State<_SubjectCard> createState() =>
      _SubjectCardState();
}

class _SubjectCardState extends State<_SubjectCard>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  bool _pressed = false;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2000),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final SubjectStyle style =
        _getSubjectStyle(widget.subject.id);

    return TweenAnimationBuilder<double>(
      tween: Tween<double>(
        begin: 0,
        end: 1,
      ),
      duration: Duration(
        milliseconds: 450 + (widget.index * 120),
      ),
      curve: Curves.easeOutBack,
      builder: (context, value, child) {
        return Opacity(
          opacity: value.clamp(0.0, 1.0),
          child: Transform.translate(
            offset: Offset(
              0,
              30 * (1 - value),
            ),
            child: Transform.scale(
              scale: 0.92 + (0.08 * value),
              child: child,
            ),
          ),
        );
      },
      child: GestureDetector(
        onTapDown: (_) {
          setState(() {
            _pressed = true;
          });
        },
        onTapCancel: () {
          setState(() {
            _pressed = false;
          });
        },
        onTapUp: (_) {
          setState(() {
            _pressed = false;
          });

          widget.onTap();
        },
        child: AnimatedScale(
          scale: _pressed ? 0.96 : 1.0,
          duration: const Duration(
            milliseconds: 120,
          ),
          child: Container(
            decoration: BoxDecoration(
              borderRadius:
                  BorderRadius.circular(28),
              boxShadow: [
                BoxShadow(
                  color:
                      style.iconColor.withValues(
                    alpha: 0.14,
                  ),
                  blurRadius: _pressed ? 8 : 18,
                  offset: Offset(
                    0,
                    _pressed ? 3 : 9,
                  ),
                ),
              ],
            ),
            child: ClipRRect(
              borderRadius:
                  BorderRadius.circular(28),
              child: Container(
                decoration: BoxDecoration(
                  color: Colors.white,
                  border: Border.all(
                    color:
                        style.backgroundColor
                            .withValues(alpha: 0.9),
                  ),
                ),
                child: Stack(
                  children: [
                    Positioned(
                      right: -30,
                      top: -30,
                      child: Container(
                        width: 110,
                        height: 110,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color:
                              style.backgroundColor
                                  .withValues(
                            alpha: 0.55,
                          ),
                        ),
                      ),
                    ),
                    Positioned(
                      right: -10,
                      bottom: -25,
                      child: Container(
                        width: 75,
                        height: 75,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color:
                              style.backgroundColor
                                  .withValues(
                            alpha: 0.28,
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      padding:
                          const EdgeInsets.all(18),
                      child: Column(
                        crossAxisAlignment:
                            CrossAxisAlignment.start,
                        children: [
                          AnimatedBuilder(
                            animation: _controller,
                            builder:
                                (context, child) {
                              final double y =
                                  math.sin(
                                        _controller
                                                .value *
                                            math.pi,
                                      ) *
                                      5;

                              return Transform.translate(
                                offset: Offset(
                                  0,
                                  y,
                                ),
                                child: child,
                              );
                            },
                            child: Container(
                              width: 70,
                              height: 70,
                              decoration:
                                  BoxDecoration(
                                color:
                                    style
                                        .backgroundColor,
                                borderRadius:
                                    BorderRadius
                                        .circular(23),
                              ),
                              child: Icon(
                                style.icon,
                                color:
                                    style.iconColor,
                                size: 38,
                              ),
                            ),
                          ),
                          const Spacer(),
                          Text(
                            widget.subject.name,
                            maxLines: 2,
                            overflow:
                                TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: Color(0xFF2B2D3B),
                              fontSize: 18,
                              height: 1.1,
                              fontWeight:
                                  FontWeight.w900,
                            ),
                          ),
                          const SizedBox(height: 7),
                          Text(
                            widget.subject.description,
                            maxLines: 2,
                            overflow:
                                TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: Color(0xFF676386),
                              fontSize: 11,
                              height: 1.35,
                              fontWeight:
                                  FontWeight.w500,
                            ),
                          ),
                          const SizedBox(height: 14),
                          Row(
                            children: [
                              Container(
                                padding:
                                    const EdgeInsets
                                        .symmetric(
                                  horizontal: 9,
                                  vertical: 6,
                                ),
                                decoration:
                                    BoxDecoration(
                                  color:
                                      style
                                          .backgroundColor,
                                  borderRadius:
                                      BorderRadius
                                          .circular(20),
                                ),
                                child: Row(
                                  mainAxisSize:
                                      MainAxisSize.min,
                                  children: [
                                    Icon(
                                      Icons
                                          .layers_rounded,
                                      color:
                                          style.iconColor,
                                      size: 14,
                                    ),
                                    const SizedBox(
                                      width: 5,
                                    ),
                                    Text(
                                      '${widget.subject.units.length} Units',
                                      style:
                                          TextStyle(
                                        color: style
                                            .iconColor,
                                        fontSize: 10,
                                        fontWeight:
                                            FontWeight
                                                .w800,
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                              const Spacer(),
                              Container(
                                width: 38,
                                height: 38,
                                decoration:
                                    BoxDecoration(
                                  color:
                                      style
                                          .backgroundColor,
                                  shape: BoxShape.circle,
                                ),
                                child: Icon(
                                  Icons
                                      .arrow_forward_rounded,
                                  color:
                                      style.iconColor,
                                  size: 19,
                                ),
                              ),
                            ],
                          ),
                        ],
                      ),
                    ),
                    Positioned(
                      right: 18,
                      top: 17,
                      child: Icon(
                        Icons.auto_awesome_rounded,
                        color:
                            style.iconColor
                                .withValues(alpha: 0.35),
                        size: 17,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

// ============================================================================
// SUBJECT STYLE
// ============================================================================

class SubjectStyle {
  final Color backgroundColor;
  final Color iconColor;
  final IconData icon;

  const SubjectStyle({
    required this.backgroundColor,
    required this.iconColor,
    required this.icon,
  });
}

// ============================================================================
// SUBJECT STYLE MAPPER
// ============================================================================

SubjectStyle _getSubjectStyle(String id) {
  switch (id.toLowerCase()) {
    case 'mathematics':
    case 'maths':
    case 'math':
      return const SubjectStyle(
        backgroundColor: Color(0xFFE8E8F7),
        iconColor: Color(0xFF676386),
        icon: Icons.calculate_rounded,
      );

    case 'science':
      return const SubjectStyle(
        backgroundColor: Color(0xFFEFF0C8),
        iconColor: Color(0xFF676386),
        icon: Icons.science_rounded,
      );

    case 'social science':
    case 'social_science':
    case 'social':
      return const SubjectStyle(
        backgroundColor: Color(0xFFF8E5D5),
        iconColor: Color(0xFFDA935D),
        icon: Icons.public_rounded,
      );

    case 'english':
      return const SubjectStyle(
        backgroundColor: Color(0xFFE8EAF8),
        iconColor: Color(0xFF494C65),
        icon: Icons.menu_book_rounded,
      );

    case 'tamil':
      return const SubjectStyle(
        backgroundColor: Color(0xFFE8EAF8),
        iconColor: Color(0xFF494C65),
        icon: Icons.language_rounded,
      );

    default:
      return const SubjectStyle(
        backgroundColor: Color(0xFFE9E9EE),
        iconColor: Color(0xFF676386),
        icon: Icons.school_rounded,
      );
  }
}

// ============================================================================
// LEARNING TIP
// ============================================================================

class _LearningTip extends StatefulWidget {
  const _LearningTip();

  @override
  State<_LearningTip> createState() =>
      _LearningTipState();
}

class _LearningTipState extends State<_LearningTip>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1800),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFFDDDE68),
        borderRadius: BorderRadius.circular(25),
        boxShadow: [
          BoxShadow(
            color:
                const Color(0xFFDDDE68)
                    .withValues(alpha: 0.22),
            blurRadius: 18,
            offset: const Offset(0, 8),
          ),
        ],
      ),
      child: Row(
        children: [
          AnimatedBuilder(
            animation: _controller,
            builder: (context, child) {
              final double angle =
                  math.sin(
                        _controller.value *
                            math.pi,
                      ) *
                      0.12;

              return Transform.rotate(
                angle: angle,
                child: child,
              );
            },
            child: Container(
              width: 54,
              height: 54,
              decoration: BoxDecoration(
                color: const Color(0xFF2B2D3B),
                borderRadius:
                    BorderRadius.circular(18),
              ),
              child: const Icon(
                Icons.lightbulb_rounded,
                color: Color(0xFFDDDE68),
                size: 29,
              ),
            ),
          ),
          const SizedBox(width: 14),
          const Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Text(
                  'Learning Tip',
                  style: TextStyle(
                    color: Color(0xFF2B2D3B),
                    fontSize: 15,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'Study one concept at a time and keep moving forward. Small steps create big discoveries!',
                  style: TextStyle(
                    color: Color(0xFF494C65),
                    fontSize: 11,
                    height: 1.35,
                    fontWeight: FontWeight.w600,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}

// ============================================================================
// MOTIVATION CARD
// ============================================================================

class _MotivationCard extends StatefulWidget {
  const _MotivationCard();

  @override
  State<_MotivationCard> createState() =>
      _MotivationCardState();
}

class _MotivationCardState
    extends State<_MotivationCard>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();

    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 2300),
    )..repeat(reverse: true);
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(22),
      decoration: BoxDecoration(
        color: const Color(0xFF494C65),
        borderRadius: BorderRadius.circular(27),
      ),
      child: Row(
        children: [
          AnimatedBuilder(
            animation: _controller,
            builder: (context, child) {
              final double y =
                  math.sin(
                        _controller.value *
                            math.pi,
                      ) *
                      6;

              return Transform.translate(
                offset: Offset(0, y),
                child: child,
              );
            },
            child: Container(
              width: 60,
              height: 60,
              decoration: BoxDecoration(
                color: const Color(0xFFDA935D),
                borderRadius:
                    BorderRadius.circular(20),
              ),
              child: const Icon(
                Icons.rocket_launch_rounded,
                color: Color(0xFF2B2D3B),
                size: 32,
              ),
            ),
          ),
          const SizedBox(width: 16),
          const Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Text(
                  'Ready to learn?',
                  style: TextStyle(
                    color: Colors.white,
                    fontSize: 17,
                    fontWeight: FontWeight.w900,
                  ),
                ),
                SizedBox(height: 4),
                Text(
                  'Choose a subject and begin your next discovery.',
                  style: TextStyle(
                    color: Color(0xFFD7D7E2),
                    fontSize: 11,
                    height: 1.35,
                  ),
                ),
              ],
            ),
          ),
          const Icon(
            Icons.arrow_forward_rounded,
            color: Color(0xFFDDDE68),
            size: 27,
          ),
        ],
      ),
    );
  }
}

// ============================================================================
// EMPTY STATE
// ============================================================================

class _EmptyCurriculum extends StatelessWidget {
  const _EmptyCurriculum();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(30),
        child: Container(
          padding: const EdgeInsets.all(30),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius:
                BorderRadius.circular(30),
            boxShadow: [
              BoxShadow(
                color:
                    const Color(0xFF2B2D3B)
                        .withValues(alpha: 0.08),
                blurRadius: 25,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: const Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              Icon(
                Icons.menu_book_rounded,
                color: Color(0xFF676386),
                size: 60,
              ),
              SizedBox(height: 18),
              Text(
                'No subjects available',
                style: TextStyle(
                  color: Color(0xFF2B2D3B),
                  fontSize: 20,
                  fontWeight: FontWeight.w900,
                ),
              ),
              SizedBox(height: 8),
              Text(
                'Please check curriculum_data.dart.',
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: Color(0xFF676386),
                  fontSize: 12,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}