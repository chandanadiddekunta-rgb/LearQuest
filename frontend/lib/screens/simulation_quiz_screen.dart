import 'package:flutter/material.dart';

import '../game/game_progress_service.dart';

class SimulationQuizScreen extends StatefulWidget {
  final String title;

  const SimulationQuizScreen({
    super.key,
    required this.title,
  });

  @override
  State<SimulationQuizScreen> createState() =>
      _SimulationQuizScreenState();
}

class _SimulationQuizScreenState
    extends State<SimulationQuizScreen> {
  late final List<_QuizQuestion> _questions;

  int _currentQuestion = 0;
  int _score = 0;
  int? _selectedAnswer;
  bool _answered = false;

  @override
  void initState() {
    super.initState();

    _questions = _questionsFor(widget.title);
  }

  List<_QuizQuestion> _questionsFor(String title) {
    final lower = title.toLowerCase();

    if (_isPhysics(lower)) {
      return _physicsQuestions(title);
    }

    if (_isBiology(lower)) {
      return _biologyQuestions(title);
    }

    return _chemistryQuestions(title);
  }

  bool _isPhysics(String title) {
    const words = [
      'electricity',
      'magnetic',
      'light',
      'reflection',
      'motion',
      'force',
      'sound',
      'wave',
      'refraction',
      'lens',
      'eye',
      'electromagnetic',
      'heat',
      'energy',
      'gravitation',
      'free fall',
      'work',
      'power',
      'pressure',
      'buoyancy',
    ];

    return words.any(title.contains);
  }

  bool _isBiology(String title) {
    const words = [
      'cell',
      'life process',
      'respiration',
      'circulation',
      'nervous',
      'plant',
      'reproduction',
      'heredity',
      'evolution',
      'ecosystem',
      'environment',
    ];

    return words.any(title.contains);
  }

  List<_QuizQuestion> _physicsQuestions(String title) {
    return [
      _QuizQuestion(
        question:
            'Which branch of science is mainly explored in "$title"?',
        options: [
          'Physics',
          'History',
          'Geography',
          'Literature',
        ],
        answer: 0,
        explanation:
            'This simulation belongs to the Physics section of LearnQuest.',
      ),
      _QuizQuestion(
        question:
            'Which quantity is commonly measured in the SI system?',
        options: [
          'Physical quantities',
          'Only colours',
          'Only sounds',
          'Only shapes',
        ],
        answer: 0,
        explanation:
            'Physics uses SI units to measure physical quantities such as length, time, mass and electric current.',
      ),
      _QuizQuestion(
        question:
            'Which instrument is useful for investigating physical phenomena?',
        options: [
          'A measuring instrument',
          'A dictionary',
          'A storybook',
          'A map only',
        ],
        answer: 0,
        explanation:
            'Physics experiments use measuring instruments to observe and quantify physical quantities.',
      ),
      _QuizQuestion(
        question:
            'What is the main purpose of a scientific simulation?',
        options: [
          'To explore how a system behaves',
          'To replace every experiment',
          'To memorize unrelated facts',
          'To avoid observation',
        ],
        answer: 0,
        explanation:
            'A simulation lets students change variables and observe how a system behaves.',
      ),
      _QuizQuestion(
        question:
            'What should a student do when investigating a physics simulation?',
        options: [
          'Change variables and observe the result',
          'Never change anything',
          'Guess without observing',
          'Ignore the measurements',
        ],
        answer: 0,
        explanation:
            'Interactive experimentation is useful because changing variables helps reveal relationships between physical quantities.',
      ),
    ];
  }

  List<_QuizQuestion> _biologyQuestions(String title) {
    return [
      _QuizQuestion(
        question:
            'Which branch of science is mainly explored in "$title"?',
        options: [
          'Biology',
          'Physics',
          'Astronomy only',
          'History',
        ],
        answer: 0,
        explanation:
            'This simulation belongs to the Biology section of LearnQuest.',
      ),
      _QuizQuestion(
        question:
            'What is the basic structural and functional unit of life?',
        options: [
          'Cell',
          'Planet',
          'Rock',
          'Metal',
        ],
        answer: 0,
        explanation:
            'The cell is considered the basic structural and functional unit of living organisms.',
      ),
      _QuizQuestion(
        question:
            'Why are biological simulations useful for students?',
        options: [
          'They help visualize biological processes',
          'They remove the need to learn concepts',
          'They only teach mathematics',
          'They prevent observation',
        ],
        answer: 0,
        explanation:
            'Simulations can make processes such as circulation, respiration and coordination easier to visualize.',
      ),
      _QuizQuestion(
        question:
            'Which process is essential for maintaining life in organisms?',
        options: [
          'Life processes',
          'Rusting',
          'Melting metal',
          'Rock formation',
        ],
        answer: 0,
        explanation:
            'Living organisms perform essential life processes such as nutrition, respiration, transport and excretion.',
      ),
      _QuizQuestion(
        question:
            'What is a good way to study a biological simulation?',
        options: [
          'Observe changes and connect them to biology concepts',
          'Click randomly without observing',
          'Ignore the labels',
          'Avoid comparing results',
        ],
        answer: 0,
        explanation:
            'Careful observation and connecting changes to biological concepts improves understanding.',
      ),
    ];
  }

  List<_QuizQuestion> _chemistryQuestions(String title) {
    return [
      _QuizQuestion(
        question:
            'Which branch of science is mainly explored in "$title"?',
        options: [
          'Chemistry',
          'History',
          'Geography',
          'Civics',
        ],
        answer: 0,
        explanation:
            'This simulation belongs to the Chemistry section of LearnQuest.',
      ),
      _QuizQuestion(
        question:
            'What is a substance made of only one type of atom called?',
        options: [
          'Element',
          'Mixture',
          'Solution',
          'Suspension',
        ],
        answer: 0,
        explanation:
            'An element contains only one type of atom.',
      ),
      _QuizQuestion(
        question:
            'What happens during a chemical reaction?',
        options: [
          'New substances can form',
          'Nothing changes',
          'Only the container changes',
          'Only the colour of the screen changes',
        ],
        answer: 0,
        explanation:
            'A chemical reaction involves rearrangement of atoms and can produce new substances.',
      ),
      _QuizQuestion(
        question:
            'Which is useful when studying a chemistry simulation?',
        options: [
          'Observing changes in substances',
          'Ignoring the experiment',
          'Changing everything randomly',
          'Avoiding measurements',
        ],
        answer: 0,
        explanation:
            'Observing changes carefully helps students understand chemical behaviour.',
      ),
      _QuizQuestion(
        question:
            'Why are models and simulations useful in chemistry?',
        options: [
          'They help visualize particles and processes',
          'They eliminate all experiments',
          'They teach only history',
          'They prevent scientific observation',
        ],
        answer: 0,
        explanation:
            'Many chemical processes happen at microscopic scales, so models and simulations help visualize them.',
      ),
    ];
  }

  void _selectAnswer(int index) {
    if (_answered) return;

    setState(() {
      _selectedAnswer = index;
      _answered = true;

      if (index == _questions[_currentQuestion].answer) {
        _score++;
      }
    });
  }

  void _nextQuestion() {
    if (!_answered) return;

    if (_currentQuestion < _questions.length - 1) {
      setState(() {
        _currentQuestion++;
        _selectedAnswer = null;
        _answered = false;
      });
    } else {
      Navigator.pushReplacement(
        context,
        MaterialPageRoute(
          builder: (_) => SimulationRewardScreen(
            title: widget.title,
            score: _score,
            totalQuestions: _questions.length,
          ),
        ),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final question = _questions[_currentQuestion];
    final progress =
        (_currentQuestion + 1) / _questions.length;

    return Scaffold(
      backgroundColor: const Color(0xFFF6F7FB),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        foregroundColor: const Color(0xFF202124),
        title: const Text(
          'Simulation Quiz',
          style: TextStyle(
            fontWeight: FontWeight.w800,
          ),
        ),
      ),
      body: SafeArea(
        child: Column(
          children: [
            Padding(
              padding: const EdgeInsets.symmetric(
                horizontal: 20,
              ),
              child: ClipRRect(
                borderRadius: BorderRadius.circular(20),
                child: LinearProgressIndicator(
                  value: progress,
                  minHeight: 8,
                  backgroundColor: Colors.black12,
                  valueColor:
                      const AlwaysStoppedAnimation<Color>(
                    Color(0xFF5B5FEF),
                  ),
                ),
              ),
            ),
            const SizedBox(height: 12),
            Text(
              'Question ${_currentQuestion + 1} of ${_questions.length}',
              style: const TextStyle(
                fontWeight: FontWeight.w700,
                color: Colors.black54,
              ),
            ),
            Expanded(
              child: SingleChildScrollView(
                padding: const EdgeInsets.all(20),
                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment.start,
                  children: [
                    Container(
                      width: double.infinity,
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius:
                            BorderRadius.circular(24),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black
                                .withValues(alpha:0.05),
                            blurRadius: 14,
                            offset: const Offset(0, 6),
                          ),
                        ],
                      ),
                      child: Column(
                        crossAxisAlignment:
                            CrossAxisAlignment.start,
                        children: [
                          Text(
                            widget.title,
                            style: const TextStyle(
                              color: Color(0xFF5B5FEF),
                              fontSize: 13,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                          const SizedBox(height: 14),
                          Text(
                            question.question,
                            style: const TextStyle(
                              fontSize: 20,
                              height: 1.35,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 18),
                    ...List.generate(
                      question.options.length,
                      (index) => _buildOption(
                        question,
                        index,
                      ),
                    ),
                    if (_answered) ...[
                      const SizedBox(height: 16),
                      _buildExplanation(question),
                    ],
                  ],
                ),
              ),
            ),
            Padding(
              padding: const EdgeInsets.fromLTRB(
                20,
                8,
                20,
                20,
              ),
              child: SizedBox(
                width: double.infinity,
                height: 56,
                child: FilledButton(
                  onPressed:
                      _answered ? _nextQuestion : null,
                  style: FilledButton.styleFrom(
                    backgroundColor:
                        const Color(0xFF5B5FEF),
                    disabledBackgroundColor:
                        Colors.black12,
                    shape: RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.circular(18),
                    ),
                  ),
                  child: Text(
                    _currentQuestion ==
                            _questions.length - 1
                        ? 'See My Reward'
                        : 'Next Question',
                    style: const TextStyle(
                      fontSize: 16,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildOption(
    _QuizQuestion question,
    int index,
  ) {
    final isSelected = _selectedAnswer == index;
    final isCorrect = question.answer == index;

    Color background = Colors.white;
    Color border = Colors.black12;
    Color iconColor = Colors.black45;

    if (_answered && isCorrect) {
      background = const Color(0xFFE8F5E9);
      border = const Color(0xFF43A047);
      iconColor = const Color(0xFF43A047);
    } else if (_answered && isSelected) {
      background = const Color(0xFFFFEBEE);
      border = const Color(0xFFE53935);
      iconColor = const Color(0xFFE53935);
    }

    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      child: Material(
        color: background,
        borderRadius: BorderRadius.circular(18),
        child: InkWell(
          onTap: () => _selectAnswer(index),
          borderRadius: BorderRadius.circular(18),
          child: Container(
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              borderRadius: BorderRadius.circular(18),
              border: Border.all(
                color: border,
                width: 1.5,
              ),
            ),
            child: Row(
              children: [
                Container(
                  width: 34,
                  height: 34,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: iconColor.withOpacity(0.10),
                  ),
                  child: Center(
                    child: Text(
                      String.fromCharCode(
                        65 + index,
                      ),
                      style: TextStyle(
                        color: iconColor,
                        fontWeight: FontWeight.w800,
                      ),
                    ),
                  ),
                ),
                const SizedBox(width: 14),
                Expanded(
                  child: Text(
                    question.options[index],
                    style: const TextStyle(
                      fontSize: 15,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ),
                if (_answered && isCorrect)
                  const Icon(
                    Icons.check_circle_rounded,
                    color: Color(0xFF43A047),
                  ),
                if (_answered &&
                    isSelected &&
                    !isCorrect)
                  const Icon(
                    Icons.cancel_rounded,
                    color: Color(0xFFE53935),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildExplanation(
    _QuizQuestion question,
  ) {
    final correct = _selectedAnswer == question.answer;

    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: correct
            ? const Color(0xFFE8F5E9)
            : const Color(0xFFFFF3E0),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Row(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          Icon(
            correct
                ? Icons.check_circle_rounded
                : Icons.lightbulb_rounded,
            color: correct
                ? const Color(0xFF43A047)
                : const Color(0xFFFF9800),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              question.explanation,
              style: const TextStyle(
                height: 1.4,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _QuizQuestion {
  final String question;
  final List<String> options;
  final int answer;
  final String explanation;

  const _QuizQuestion({
    required this.question,
    required this.options,
    required this.answer,
    required this.explanation,
  });
}


// ============================================================
// REWARD SCREEN
// ============================================================

class SimulationRewardScreen extends StatefulWidget {
  final String title;
  final int score;
  final int totalQuestions;

  const SimulationRewardScreen({
    super.key,
    required this.title,
    required this.score,
    required this.totalQuestions,
  });

  @override
  State<SimulationRewardScreen> createState() =>
      _SimulationRewardScreenState();
}

class _SimulationRewardScreenState
    extends State<SimulationRewardScreen> {
  GameResult? _result;
  bool _saving = true;

  @override
  void initState() {
    super.initState();
    _saveResult();
  }

  Future<void> _saveResult() async {
    final reward = _calculateReward();

    try {
      final result =
          await GameProgressService.instance
              .recordSimulationResult(
        simulationTitle: widget.title,
        score: widget.score,
        quizXp: reward.xp,
        stars: reward.stars,
        badge: reward.badge,
      );

      if (!mounted) return;

      setState(() {
        _result = result;
        _saving = false;
      });
    } catch (_) {
      if (!mounted) return;

      setState(() {
        _saving = false;
      });
    }
  }

  _RewardData _calculateReward() {
    switch (widget.score) {
      case 5:
        return const _RewardData(
          xp: 100,
          stars: 3,
          badge: 'Perfect Scientist',
          message:
              'Outstanding! You mastered this challenge.',
        );

      case 4:
        return const _RewardData(
          xp: 80,
          stars: 3,
          badge: 'Brilliant Explorer',
          message:
              'Excellent work! You understand the concepts very well.',
        );

      case 3:
        return const _RewardData(
          xp: 60,
          stars: 2,
          badge: 'Great Explorer',
          message:
              'Great job! Keep experimenting and learning.',
        );

      case 2:
        return const _RewardData(
          xp: 40,
          stars: 1,
          badge: 'Curious Learner',
          message:
              'Good start! Try the simulation again to improve.',
        );

      case 1:
        return const _RewardData(
          xp: 20,
          stars: 1,
          badge: 'Keep Learning',
          message:
              'Every experiment teaches you something new.',
        );

      default:
        return const _RewardData(
          xp: 10,
          stars: 0,
          badge: 'Practice Again',
          message:
              'Keep exploring. Your next attempt can be even better!',
        );
    }
  }

  @override
  Widget build(BuildContext context) {
    final reward = _calculateReward();

    return PopScope(
      canPop: false,
      child: Scaffold(
        backgroundColor: const Color(0xFFF6F7FB),
        appBar: AppBar(
          automaticallyImplyLeading: false,
          backgroundColor: Colors.transparent,
          elevation: 0,
          title: const Text(
            'Simulation Complete',
            style: TextStyle(
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
        body: SafeArea(
          child: _saving
              ? const Center(
                  child: CircularProgressIndicator(
                    color: Color(0xFF5B5FEF),
                  ),
                )
              : SingleChildScrollView(
                  padding: const EdgeInsets.all(20),
                  child: Column(
                    children: [
                      const SizedBox(height: 15),

                      // Trophy
                      Container(
                        width: 120,
                        height: 120,
                        decoration: BoxDecoration(
                          shape: BoxShape.circle,
                          color: const Color(0xFFFFC107)
                              .withOpacity(0.15),
                        ),
                        child: const Icon(
                          Icons.emoji_events_rounded,
                          size: 70,
                          color: Color(0xFFFFB300),
                        ),
                      ),

                      const SizedBox(height: 20),

                      const Text(
                        'Amazing Work!',
                        style: TextStyle(
                          fontSize: 30,
                          fontWeight: FontWeight.w900,
                        ),
                      ),

                      const SizedBox(height: 8),

                      Text(
                        widget.title,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 15,
                          color: Colors.black54,
                          fontWeight: FontWeight.w600,
                        ),
                      ),

                      const SizedBox(height: 22),

                      // Score
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(22),
                        decoration: BoxDecoration(
                          color: Colors.white,
                          borderRadius:
                              BorderRadius.circular(24),
                          boxShadow: [
                            BoxShadow(
                              color:
                                  Colors.black.withOpacity(0.05),
                              blurRadius: 16,
                              offset: const Offset(0, 7),
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            const Text(
                              'YOUR SCORE',
                              style: TextStyle(
                                fontSize: 12,
                                letterSpacing: 1.5,
                                fontWeight: FontWeight.w800,
                                color: Colors.black45,
                              ),
                            ),
                            const SizedBox(height: 8),
                            Text(
                              '${widget.score}/${widget.totalQuestions}',
                              style: const TextStyle(
                                fontSize: 46,
                                fontWeight: FontWeight.w900,
                                color: Color(0xFF5B5FEF),
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 16),

                      // Rewards
                      Row(
                        children: [
                          Expanded(
                            child: _RewardCard(
                              icon: Icons.bolt_rounded,
                              value:
                                  '+${reward.xp + 25}',
                              label: 'XP',
                              color:
                                  const Color(0xFFFF9800),
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: _RewardCard(
                              icon:
                                  Icons.star_rounded,
                              value:
                                  '${reward.stars}',
                              label: 'Stars',
                              color:
                                  const Color(0xFFFFC107),
                            ),
                          ),
                        ],
                      ),

                      const SizedBox(height: 16),

                      // Badge
                      Container(
                        width: double.infinity,
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          gradient:
                              const LinearGradient(
                            colors: [
                              Color(0xFF5B5FEF),
                              Color(0xFF7B61FF),
                            ],
                          ),
                          borderRadius:
                              BorderRadius.circular(22),
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 58,
                              height: 58,
                              decoration:
                                  BoxDecoration(
                                color: Colors.white
                                    .withOpacity(0.18),
                                shape: BoxShape.circle,
                              ),
                              child: const Icon(
                                Icons.military_tech_rounded,
                                color: Colors.white,
                                size: 34,
                              ),
                            ),
                            const SizedBox(width: 16),
                            Expanded(
                              child: Column(
                                crossAxisAlignment:
                                    CrossAxisAlignment.start,
                                children: [
                                  const Text(
                                    'BADGE EARNED',
                                    style: TextStyle(
                                      color:
                                          Colors.white70,
                                      fontSize: 11,
                                      fontWeight:
                                          FontWeight.w800,
                                      letterSpacing: 1,
                                    ),
                                  ),
                                  const SizedBox(
                                    height: 4,
                                  ),
                                  Text(
                                    reward.badge,
                                    style:
                                        const TextStyle(
                                      color: Colors.white,
                                      fontSize: 19,
                                      fontWeight:
                                          FontWeight.w900,
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ],
                        ),
                      ),

                      const SizedBox(height: 16),

                      Text(
                        reward.message,
                        textAlign: TextAlign.center,
                        style: const TextStyle(
                          fontSize: 15,
                          height: 1.4,
                          color: Colors.black54,
                          fontWeight: FontWeight.w600,
                        ),
                      ),

                      if (_result != null) ...[
                        const SizedBox(height: 14),
                        Text(
                          'Total XP: ${_result!.totalXp}  •  Total Stars: ${_result!.totalStars}',
                          textAlign: TextAlign.center,
                          style: const TextStyle(
                            fontWeight: FontWeight.w700,
                            color: Color(0xFF5B5FEF),
                          ),
                        ),
                      ],

                      const SizedBox(height: 28),

                      SizedBox(
                        width: double.infinity,
                        height: 56,
                        child: FilledButton.icon(
                          onPressed: () {
                            Navigator.pop(
                              context,
                              true,
                            );
                          },
                          icon: const Icon(
                            Icons.games_rounded,
                          ),
                          label: const Text(
                            'Back to Game Zone',
                            style: TextStyle(
                              fontSize: 16,
                              fontWeight:
                                  FontWeight.w800,
                            ),
                          ),
                          style:
                              FilledButton.styleFrom(
                            backgroundColor:
                                const Color(0xFF5B5FEF),
                            shape:
                                RoundedRectangleBorder(
                              borderRadius:
                                  BorderRadius.circular(
                                18,
                              ),
                            ),
                          ),
                        ),
                      ),

                      const SizedBox(height: 12),
                    ],
                  ),
                ),
        ),
      ),
    );
  }
}

class _RewardCard extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;
  final Color color;

  const _RewardCard({
    required this.icon,
    required this.value,
    required this.label,
    required this.color,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(
        vertical: 18,
      ),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        children: [
          Icon(
            icon,
            color: color,
            size: 30,
          ),
          const SizedBox(height: 7),
          Text(
            value,
            style: const TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.w900,
            ),
          ),
          Text(
            label,
            style: const TextStyle(
              fontSize: 12,
              color: Colors.black45,
              fontWeight: FontWeight.w700,
            ),
          ),
        ],
      ),
    );
  }
}

class _RewardData {
  final int xp;
  final int stars;
  final String badge;
  final String message;

  const _RewardData({
    required this.xp,
    required this.stars,
    required this.badge,
    required this.message,
  });
}