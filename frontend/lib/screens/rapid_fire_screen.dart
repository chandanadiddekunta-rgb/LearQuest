import 'package:flutter/material.dart';

class RapidFireScreen extends StatefulWidget {
  const RapidFireScreen({super.key});

  @override
  State<RapidFireScreen> createState() => _RapidFireScreenState();
}

class _RapidFireScreenState extends State<RapidFireScreen> {
  int currentQuestion = 0;
  int score = 0;
  int selectedAnswer = -1;
  bool answered = false;

  final List<_QuizQuestion> questions = const [
    _QuizQuestion(
      question: 'What is 12 × 5?',
      options: ['50', '60', '70', '55'],
      answer: 1,
    ),
    _QuizQuestion(
      question: 'Which planet is known as the Red Planet?',
      options: ['Earth', 'Venus', 'Mars', 'Jupiter'],
      answer: 2,
    ),
    _QuizQuestion(
      question: 'What is the chemical symbol for water?',
      options: ['CO₂', 'H₂O', 'O₂', 'NaCl'],
      answer: 1,
    ),
    _QuizQuestion(
      question: 'How many sides does a triangle have?',
      options: ['2', '3', '4', '5'],
      answer: 1,
    ),
    _QuizQuestion(
      question: 'Which is the largest continent?',
      options: ['Africa', 'Europe', 'Asia', 'Australia'],
      answer: 2,
    ),
    _QuizQuestion(
      question: 'What is 100 ÷ 4?',
      options: ['20', '25', '30', '40'],
      answer: 1,
    ),
    _QuizQuestion(
      question: 'Which gas do plants mainly absorb?',
      options: ['Oxygen', 'Nitrogen', 'Carbon dioxide', 'Hydrogen'],
      answer: 2,
    ),
    _QuizQuestion(
      question: 'What is the square of 9?',
      options: ['18', '72', '81', '99'],
      answer: 2,
    ),
    _QuizQuestion(
      question: 'Which organ pumps blood through the body?',
      options: ['Lungs', 'Brain', 'Heart', 'Kidney'],
      answer: 2,
    ),
    _QuizQuestion(
      question: 'What is 15 + 27?',
      options: ['32', '42', '52', '40'],
      answer: 1,
    ),
  ];

  void selectAnswer(int index) {
    if (answered) return;

    setState(() {
      selectedAnswer = index;
      answered = true;

      if (index == questions[currentQuestion].answer) {
        score++;
      }
    });
  }

  void nextQuestion() {
    if (currentQuestion < questions.length - 1) {
      setState(() {
        currentQuestion++;
        selectedAnswer = -1;
        answered = false;
      });
    } else {
      showResult();
    }
  }

  void showResult() {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) {
        return AlertDialog(
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(24),
          ),
          title: const Text(
            '🎉 Game Complete!',
            textAlign: TextAlign.center,
            style: TextStyle(
              fontWeight: FontWeight.bold,
            ),
          ),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.emoji_events_rounded,
                size: 70,
                color: Color(0xFFFFA726),
              ),
              const SizedBox(height: 15),
              Text(
                '$score / ${questions.length}',
                style: const TextStyle(
                  fontSize: 32,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 6),
              const Text(
                'Your Score',
                style: TextStyle(
                  color: Color(0xFF777783),
                ),
              ),
            ],
          ),
          actionsAlignment: MainAxisAlignment.center,
          actions: [
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);

                setState(() {
                  currentQuestion = 0;
                  score = 0;
                  selectedAnswer = -1;
                  answered = false;
                });
              },
              style: ElevatedButton.styleFrom(
                backgroundColor: const Color(0xFF5B5FEF),
                foregroundColor: Colors.white,
                elevation: 0,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(14),
                ),
              ),
              child: const Text('Play Again'),
            ),
            const SizedBox(width: 8),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
                Navigator.pop(context);
              },
              child: const Text('Exit'),
            ),
          ],
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final question = questions[currentQuestion];

    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FC),

      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        leading: IconButton(
          icon: const Icon(
            Icons.arrow_back_ios_new_rounded,
            color: Color(0xFF1F2937),
          ),
          onPressed: () {
            Navigator.pop(context);
          },
        ),
        title: const Text(
          'Rapid Fire',
          style: TextStyle(
            color: Color(0xFF1F2937),
            fontWeight: FontWeight.bold,
          ),
        ),
      ),

      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.fromLTRB(20, 10, 20, 30),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              // =====================================================
              // GAME HEADER
              // =====================================================

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Color(0xFF5B5FEF),
                      Color(0xFF8B5CF6),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(26),
                ),
                child: Row(
                  children: [
                    Container(
                      width: 58,
                      height: 58,
                      decoration: BoxDecoration(
                        color: Colors.white.withValues(alpha: .18),
                        shape: BoxShape.circle,
                      ),
                      child: const Icon(
                        Icons.flash_on_rounded,
                        color: Colors.white,
                        size: 32,
                      ),
                    ),
                    const SizedBox(width: 15),
                    const Expanded(
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Text(
                            'Rapid Fire ⚡',
                            style: TextStyle(
                              color: Colors.white,
                              fontSize: 21,
                              fontWeight: FontWeight.bold,
                            ),
                          ),
                          SizedBox(height: 4),
                          Text(
                            'Answer quickly and earn XP!',
                            style: TextStyle(
                              color: Colors.white70,
                              fontSize: 12,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 20),

              // =====================================================
              // SCORE / PROGRESS
              // =====================================================

              Row(
                children: [
                  Expanded(
                    child: _InfoCard(
                      icon: Icons.help_outline_rounded,
                      value:
                          '${currentQuestion + 1}/${questions.length}',
                      label: 'Question',
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: _InfoCard(
                      icon: Icons.star_rounded,
                      value: '$score',
                      label: 'Score',
                    ),
                  ),
                ],
              ),

              const SizedBox(height: 22),

              // =====================================================
              // PROGRESS BAR
              // =====================================================

              ClipRRect(
                borderRadius: BorderRadius.circular(10),
                child: LinearProgressIndicator(
                  value: (currentQuestion + 1) / questions.length,
                  minHeight: 8,
                ),
              ),

              const SizedBox(height: 28),

              // =====================================================
              // QUESTION
              // =====================================================

              const Text(
                'Question',
                style: TextStyle(
                  color: Color(0xFF777783),
                  fontSize: 12,
                  fontWeight: FontWeight.w600,
                ),
              ),

              const SizedBox(height: 8),

              Container(
                width: double.infinity,
                padding: const EdgeInsets.all(22),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(24),
                  border: Border.all(
                    color: const Color(0xFFE8E8EF),
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withValues(alpha: .04),
                      blurRadius: 12,
                      offset: const Offset(0, 5),
                    ),
                  ],
                ),
                child: Text(
                  question.question,
                  style: const TextStyle(
                    color: Color(0xFF1F2937),
                    fontSize: 20,
                    fontWeight: FontWeight.bold,
                    height: 1.35,
                  ),
                ),
              ),

              const SizedBox(height: 22),

              // =====================================================
              // OPTIONS
              // =====================================================

              ...List.generate(
                question.options.length,
                (index) {
                  final isCorrect =
                      index == question.answer;
                  final isSelected =
                      index == selectedAnswer;

                  Color backgroundColor =
                      Colors.white;

                  Color borderColor =
                      const Color(0xFFE8E8EF);

                  Color textColor =
                      const Color(0xFF1F2937);

                  if (answered && isCorrect) {
                    backgroundColor =
                        const Color(0xFFE8F8EF);
                    borderColor =
                        const Color(0xFF25A55F);
                    textColor =
                        const Color(0xFF198A4C);
                  } else if (answered && isSelected) {
                    backgroundColor =
                        const Color(0xFFFFECEC);
                    borderColor =
                        const Color(0xFFE05252);
                    textColor =
                        const Color(0xFFD63D3D);
                  }

                  return Padding(
                    padding:
                        const EdgeInsets.only(bottom: 12),
                    child: InkWell(
                      borderRadius:
                          BorderRadius.circular(18),
                      onTap: () {
                        selectAnswer(index);
                      },
                      child: Container(
                        width: double.infinity,
                        padding: const EdgeInsets.symmetric(
                          horizontal: 17,
                          vertical: 17,
                        ),
                        decoration: BoxDecoration(
                          color: backgroundColor,
                          borderRadius:
                              BorderRadius.circular(18),
                          border: Border.all(
                            color: borderColor,
                            width: 1.4,
                          ),
                        ),
                        child: Row(
                          children: [
                            Container(
                              width: 38,
                              height: 38,
                              decoration: BoxDecoration(
                                color: answered && isCorrect
                                    ? const Color(0xFFD5F3E2)
                                    : answered && isSelected
                                        ? const Color(0xFFFFDADA)
                                        : const Color(0xFFF0F1F7),
                                shape: BoxShape.circle,
                              ),
                              alignment: Alignment.center,
                              child: answered && isCorrect
                                  ? const Icon(
                                      Icons.check_rounded,
                                      color:
                                          Color(0xFF198A4C),
                                    )
                                  : answered && isSelected
                                      ? const Icon(
                                          Icons.close_rounded,
                                          color:
                                              Color(0xFFD63D3D),
                                        )
                                      : Text(
                                          String.fromCharCode(
                                            65 + index,
                                          ),
                                          style:
                                              const TextStyle(
                                            fontWeight:
                                                FontWeight.bold,
                                          ),
                                        ),
                            ),
                            const SizedBox(width: 13),
                            Expanded(
                              child: Text(
                                question.options[index],
                                style: TextStyle(
                                  color: textColor,
                                  fontSize: 15,
                                  fontWeight:
                                      FontWeight.w600,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),
                  );
                },
              ),

              const SizedBox(height: 10),

              // =====================================================
              // NEXT BUTTON
              // =====================================================

              SizedBox(
                width: double.infinity,
                height: 52,
                child: ElevatedButton(
                  onPressed:
                      answered ? nextQuestion : null,
                  style: ElevatedButton.styleFrom(
                    backgroundColor:
                        const Color(0xFF5B5FEF),
                    foregroundColor: Colors.white,
                    disabledBackgroundColor:
                        const Color(0xFFD7D7E2),
                    disabledForegroundColor:
                        const Color(0xFF8B8B99),
                    elevation: 0,
                    shape: RoundedRectangleBorder(
                      borderRadius:
                          BorderRadius.circular(16),
                    ),
                  ),
                  child: Text(
                    currentQuestion ==
                            questions.length - 1
                        ? 'Finish Game'
                        : 'Next Question',
                    style: const TextStyle(
                      fontSize: 14,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 14),

              if (!answered)
                const Center(
                  child: Text(
                    'Choose an answer to continue',
                    style: TextStyle(
                      color: Color(0xFF9999A5),
                      fontSize: 11,
                    ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }
}

// ===============================================================
// QUIZ QUESTION MODEL
// ===============================================================

class _QuizQuestion {
  final String question;
  final List<String> options;
  final int answer;

  const _QuizQuestion({
    required this.question,
    required this.options,
    required this.answer,
  });
}

// ===============================================================
// INFO CARD
// ===============================================================

class _InfoCard extends StatelessWidget {
  final IconData icon;
  final String value;
  final String label;

  const _InfoCard({
    required this.icon,
    required this.value,
    required this.label,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(
          color: const Color(0xFFE8E8EF),
        ),
      ),
      child: Row(
        children: [
          Container(
            width: 38,
            height: 38,
            decoration: BoxDecoration(
              color: const Color(0xFFEDEBFF),
              borderRadius: BorderRadius.circular(12),
            ),
            child: Icon(
              icon,
              color: const Color(0xFF5B5FEF),
              size: 20,
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Text(
                  value,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  label,
                  style: const TextStyle(
                    color: Color(0xFF92929D),
                    fontSize: 9,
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