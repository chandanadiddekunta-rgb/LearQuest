import 'package:flutter/material.dart';

import '../data/topic_content_data.dart';
import '../models/subject.dart';

class TopicLearningScreen extends StatefulWidget {
  final Topic topic;
  final Unit unit;

  const TopicLearningScreen({
    super.key,
    required this.topic,
    required this.unit,
  });

  @override
  State<TopicLearningScreen> createState() =>
      _TopicLearningScreenState();
}

class _TopicLearningScreenState
    extends State<TopicLearningScreen> {
  bool _completed = false;

  @override
  Widget build(BuildContext context) {
    final content = getTopicContent(widget.topic.id);

    return Scaffold(
      backgroundColor: const Color(0xFFF7F8FC),
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        elevation: 0,
        title: Text(
          widget.topic.name,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: const TextStyle(
            fontWeight: FontWeight.w800,
          ),
        ),
      ),
      body: content == null
          ? _buildUnavailableContent()
          : _buildContent(content),
    );
  }

  Widget _buildUnavailableContent() {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 40),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildTopicHeader(
            title: widget.topic.name,
            unit: widget.unit.name,
          ),
          const SizedBox(height: 20),
          _sectionCard(
            icon: Icons.info_outline_rounded,
            color: const Color(0xFF5B5FEF),
            title: 'Content Coming Soon',
            child: Text(
              'Detailed learning content for this topic is being prepared. '
              'The topic has already been added to the curriculum, and its '
              'content can be connected through topic_content_data.dart.',
              style: const TextStyle(
                color: Color(0xFF5F6472),
                fontSize: 14,
                height: 1.6,
              ),
            ),
          ),
          const SizedBox(height: 16),
          _buildUnavailableExamCard(),
          const SizedBox(height: 24),
          _buildCompletionButton(),
        ],
      ),
    );
  }

  Widget _buildContent(dynamic content) {
    return SingleChildScrollView(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 40),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _buildTopicHeader(
            title: content.topic,
            unit: content.unit,
          ),

          const SizedBox(height: 18),

          _sectionCard(
            icon: Icons.flag_rounded,
            color: const Color(0xFF5B5FEF),
            title: 'Learning Objective',
            child: Text(
              content.objective,
              style: const TextStyle(
                fontSize: 14,
                height: 1.65,
                color: Color(0xFF4B5563),
              ),
            ),
          ),

          const SizedBox(height: 16),

          _sectionCard(
            icon: Icons.menu_book_rounded,
            color: const Color(0xFF2563EB),
            title: 'Concept Explanation',
            child: Text(
              content.explanation,
              style: const TextStyle(
                fontSize: 14,
                height: 1.7,
                color: Color(0xFF4B5563),
              ),
            ),
          ),

          const SizedBox(height: 16),

          _buildKeyConcepts(content),

          const SizedBox(height: 16),

          if (content.definitions.isNotEmpty) ...[
            _buildDefinitions(content),
            const SizedBox(height: 16),
          ],

          if (content.formulas.isNotEmpty) ...[
            _buildFormulas(content),
            const SizedBox(height: 16),
          ],

          if (content.steps.isNotEmpty) ...[
            _buildSteps(content),
            const SizedBox(height: 16),
          ],

          if (content.workedExamples.isNotEmpty) ...[
            _buildWorkedExamples(content),
            const SizedBox(height: 16),
          ],

          if (content.applications.isNotEmpty) ...[
            _buildApplications(content),
            const SizedBox(height: 16),
          ],

          if (content.commonMistakes.isNotEmpty) ...[
            _buildCommonMistakes(content),
            const SizedBox(height: 16),
          ],

          if (content.importantTerms.isNotEmpty) ...[
            _buildImportantTerms(content),
            const SizedBox(height: 16),
          ],

          _buildExamQuestions(content),

          const SizedBox(height: 16),

          _buildQuickRevision(content),

          const SizedBox(height: 20),

          _buildLearningFlow(),

          const SizedBox(height: 20),

          _buildCompletionButton(),
        ],
      ),
    );
  }

  Widget _buildTopicHeader({
    required String title,
    required String unit,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [
            Color(0xFF676386),
            Color(0xFF494C65),
          ],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            padding: const EdgeInsets.symmetric(
              horizontal: 11,
              vertical: 6,
            ),
            decoration: BoxDecoration(
              color: Colors.white.withOpacity(0.14),
              borderRadius: BorderRadius.circular(20),
            ),
            child: const Text(
              'CLASS 10 • TAMIL NADU STATE BOARD',
              style: TextStyle(
                color: Colors.white,
                fontSize: 9,
                fontWeight: FontWeight.w800,
                letterSpacing: 0.6,
              ),
            ),
          ),
          const SizedBox(height: 14),
          Text(
            title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 23,
              fontWeight: FontWeight.w900,
              height: 1.15,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            unit,
            style: const TextStyle(
              color: Colors.white70,
              fontSize: 12,
              height: 1.4,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildKeyConcepts(dynamic content) {
    return _sectionCard(
      icon: Icons.lightbulb_rounded,
      color: const Color(0xFFF59E0B),
      title: 'Key Concepts',
      child: Column(
        children: [
          for (int i = 0; i < content.keyConcepts.length; i++)
            _conceptTile(
              number: i + 1,
              title: content.keyConcepts[i].title,
              description:
                  content.keyConcepts[i].description,
              isLast:
                  i == content.keyConcepts.length - 1,
            ),
        ],
      ),
    );
  }

  Widget _buildDefinitions(dynamic content) {
    return _sectionCard(
      icon: Icons.menu_book_rounded,
      color: const Color(0xFF7C3AED),
      title: 'Important Definitions',
      child: Column(
        children: [
          for (int i = 0; i < content.definitions.length; i++)
            Container(
              width: double.infinity,
              margin: EdgeInsets.only(
                bottom:
                    i == content.definitions.length - 1
                        ? 0
                        : 12,
              ),
              padding: const EdgeInsets.all(14),
              decoration: BoxDecoration(
                color: const Color(0xFFF7F5FF),
                borderRadius: BorderRadius.circular(15),
              ),
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [
                  Text(
                    content.definitions[i].term,
                    style: const TextStyle(
                      color: Color(0xFF6D28D9),
                      fontSize: 14,
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(height: 6),
                  Text(
                    content.definitions[i].definition,
                    style: const TextStyle(
                      color: Color(0xFF4B5563),
                      fontSize: 13,
                      height: 1.55,
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildFormulas(dynamic content) {
    return _sectionCard(
      icon: Icons.functions_rounded,
      color: const Color(0xFF059669),
      title: 'Formulas & Relations',
      child: Column(
        children: [
          for (int i = 0; i < content.formulas.length; i++)
            Container(
              width: double.infinity,
              margin: EdgeInsets.only(
                bottom:
                    i == content.formulas.length - 1
                        ? 0
                        : 14,
              ),
              padding: const EdgeInsets.all(15),
              decoration: BoxDecoration(
                color: const Color(0xFFF0FDF4),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: const Color(0xFFD1FAE5),
                ),
              ),
              child: Column(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [
                  Text(
                    content.formulas[i].name,
                    style: const TextStyle(
                      fontWeight: FontWeight.w800,
                      color: Color(0xFF047857),
                      fontSize: 13,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Container(
                    width: double.infinity,
                    padding: const EdgeInsets.symmetric(
                      horizontal: 14,
                      vertical: 13,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Text(
                      content.formulas[i].formula,
                      style: const TextStyle(
                        fontSize: 17,
                        fontWeight: FontWeight.w900,
                        color: Color(0xFF1F2937),
                      ),
                    ),
                  ),
                  const SizedBox(height: 9),
                  Text(
                    content.formulas[i].explanation,
                    style: const TextStyle(
                      fontSize: 12,
                      height: 1.5,
                      color: Color(0xFF4B5563),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildSteps(dynamic content) {
    return _sectionCard(
      icon: Icons.route_rounded,
      color: const Color(0xFFEA580C),
      title: 'Step-by-Step Learning',
      child: Column(
        children: [
          for (int i = 0; i < content.steps.length; i++)
            _stepTile(
              number: content.steps[i].number,
              title: content.steps[i].title,
              description:
                  content.steps[i].description,
              isLast:
                  i == content.steps.length - 1,
            ),
        ],
      ),
    );
  }

  Widget _buildWorkedExamples(dynamic content) {
    return _sectionCard(
      icon: Icons.calculate_rounded,
      color: const Color(0xFF2563EB),
      title: 'Worked Examples',
      child: Column(
        children: [
          for (int i = 0;
              i < content.workedExamples.length;
              i++)
            _workedExample(
              index: i + 1,
              example: content.workedExamples[i],
            ),
        ],
      ),
    );
  }

  Widget _buildApplications(dynamic content) {
    return _sectionCard(
      icon: Icons.public_rounded,
      color: const Color(0xFF0891B2),
      title: 'Applications & Examples in Daily Life',
      child: Column(
        children: [
          for (final item in content.applications)
            _bulletItem(
              icon: Icons.check_circle_rounded,
              text: item,
              color: const Color(0xFF0891B2),
            ),
        ],
      ),
    );
  }

  Widget _buildCommonMistakes(dynamic content) {
    return _sectionCard(
      icon: Icons.warning_amber_rounded,
      color: const Color(0xFFDC2626),
      title: 'Common Mistakes to Avoid',
      child: Column(
        children: [
          for (final item in content.commonMistakes)
            _bulletItem(
              icon: Icons.close_rounded,
              text: item,
              color: const Color(0xFFDC2626),
            ),
        ],
      ),
    );
  }

  Widget _buildImportantTerms(dynamic content) {
    return _sectionCard(
      icon: Icons.sell_rounded,
      color: const Color(0xFF4F46E5),
      title: 'Important Terms',
      child: Wrap(
        spacing: 8,
        runSpacing: 8,
        children: [
          for (final term in content.importantTerms)
            Container(
              padding: const EdgeInsets.symmetric(
                horizontal: 11,
                vertical: 8,
              ),
              decoration: BoxDecoration(
                color: const Color(0xFFEEF2FF),
                borderRadius: BorderRadius.circular(20),
              ),
              child: Text(
                term,
                style: const TextStyle(
                  color: Color(0xFF4338CA),
                  fontSize: 11,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
        ],
      ),
    );
  }

  Widget _buildExamQuestions(dynamic content) {
    return _sectionCard(
      icon: Icons.quiz_rounded,
      color: const Color(0xFFDB2777),
      title: 'Important Exam Questions',
      child: Column(
        children: [
          _questionGroup(
            title: '1 Mark Questions',
            questions:
                content.examQuestions.oneMark,
            color: const Color(0xFFDB2777),
          ),
          const SizedBox(height: 14),
          _questionGroup(
            title: '2 Mark Questions',
            questions:
                content.examQuestions.twoMark,
            color: const Color(0xFF9333EA),
          ),
          const SizedBox(height: 14),
          _questionGroup(
            title: '3 Mark Questions',
            questions:
                content.examQuestions.threeMark,
            color: const Color(0xFF2563EB),
          ),
          const SizedBox(height: 14),
          _questionGroup(
            title: '5 Mark Questions',
            questions:
                content.examQuestions.fiveMark,
            color: const Color(0xFF059669),
          ),
        ],
      ),
    );
  }

  Widget _buildQuickRevision(dynamic content) {
    return _sectionCard(
      icon: Icons.flash_on_rounded,
      color: const Color(0xFFF59E0B),
      title: 'Quick Revision',
      child: Column(
        children: [
          for (final item in content.quickRevision)
            _bulletItem(
              icon: Icons.bolt_rounded,
              text: item,
              color: const Color(0xFFF59E0B),
            ),
        ],
      ),
    );
  }

  Widget _buildLearningFlow() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: const Color(0xFF2B2D3B),
        borderRadius: BorderRadius.circular(20),
      ),
      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          const Text(
            'EXAM LEARNING FLOW',
            style: TextStyle(
              color: Colors.white70,
              fontSize: 10,
              fontWeight: FontWeight.w800,
              letterSpacing: 1,
            ),
          ),
          const SizedBox(height: 14),
          Row(
            children: [
              _flowItem(
                'IMPORTANT\nTERMS',
                Icons.sell_rounded,
              ),
              _flowArrow(),
              _flowItem(
                'CONCEPT\nEXPLANATION',
                Icons.menu_book_rounded,
              ),
              _flowArrow(),
              _flowItem(
                'EXAMPLE /\nAPPLICATION',
                Icons.lightbulb_rounded,
              ),
              _flowArrow(),
              _flowItem(
                'EXAM\nANSWER',
                Icons.edit_note_rounded,
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _flowItem(
    String text,
    IconData icon,
  ) {
    return Expanded(
      child: Column(
        children: [
          Icon(
            icon,
            color: Colors.white,
            size: 20,
          ),
          const SizedBox(height: 7),
          Text(
            text,
            textAlign: TextAlign.center,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 8,
              fontWeight: FontWeight.w700,
              height: 1.25,
            ),
          ),
        ],
      ),
    );
  }

  Widget _flowArrow() {
    return const Icon(
      Icons.arrow_forward_rounded,
      color: Colors.white38,
      size: 15,
    );
  }

  Widget _buildCompletionButton() {
    return SizedBox(
      width: double.infinity,
      height: 56,
      child: FilledButton.icon(
        onPressed: () {
          setState(() {
            _completed = true;
          });

          ScaffoldMessenger.of(context)
              .showSnackBar(
            const SnackBar(
              content: Text(
                'Topic completed! +20 XP',
              ),
              behavior:
                  SnackBarBehavior.floating,
            ),
          );
        },
        icon: Icon(
          _completed
              ? Icons.check_circle_rounded
              : Icons.emoji_events_rounded,
        ),
        label: Text(
          _completed
              ? 'Topic Completed'
              : 'Mark Topic Completed • +20 XP',
          style: const TextStyle(
            fontWeight: FontWeight.w800,
            fontSize: 14,
          ),
        ),
        style: FilledButton.styleFrom(
          backgroundColor: _completed
              ? const Color(0xFF059669)
              : const Color(0xFF5B5FEF),
          foregroundColor: Colors.white,
          shape: RoundedRectangleBorder(
            borderRadius:
                BorderRadius.circular(18),
          ),
        ),
      ),
    );
  }

  Widget _buildUnavailableExamCard() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: const Color(0xFFE5E7EB),
        ),
      ),
      child: const Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          Text(
            'What will appear here?',
            style: TextStyle(
              fontSize: 15,
              fontWeight: FontWeight.w800,
            ),
          ),
          SizedBox(height: 10),
          Text(
            'Topic-specific 1-mark, 2-mark, 3-mark and 5-mark questions will be added here.',
            style: TextStyle(
              color: Color(0xFF6B7280),
              fontSize: 13,
              height: 1.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _sectionCard({
    required IconData icon,
    required Color color,
    required String title,
    required Widget child,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: const Color(0xFFE9EAF0),
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.025),
            blurRadius: 12,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 40,
                height: 40,
                decoration: BoxDecoration(
                  color: color.withOpacity(0.10),
                  borderRadius:
                      BorderRadius.circular(12),
                ),
                child: Icon(
                  icon,
                  color: color,
                  size: 21,
                ),
              ),
              const SizedBox(width: 11),
              Expanded(
                child: Text(
                  title,
                  style: const TextStyle(
                    color: Color(0xFF1F2937),
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                  ),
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

  Widget _conceptTile({
    required int number,
    required String title,
    required String description,
    required bool isLast,
  }) {
    return Padding(
      padding: EdgeInsets.only(
        bottom: isLast ? 0 : 14,
      ),
      child: Row(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          Container(
            width: 31,
            height: 31,
            decoration: const BoxDecoration(
              color: Color(0xFFFFF7E6),
              shape: BoxShape.circle,
            ),
            child: Center(
              child: Text(
                '$number',
                style: const TextStyle(
                  color: Color(0xFFD97706),
                  fontWeight: FontWeight.w800,
                  fontSize: 12,
                ),
              ),
            ),
          ),
          const SizedBox(width: 11),
          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontWeight: FontWeight.w800,
                    fontSize: 13,
                    color: Color(0xFF1F2937),
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: const TextStyle(
                    fontSize: 12,
                    height: 1.5,
                    color: Color(0xFF6B7280),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _stepTile({
    required int number,
    required String title,
    required String description,
    required bool isLast,
  }) {
    return Padding(
      padding: EdgeInsets.only(
        bottom: isLast ? 0 : 16,
      ),
      child: Row(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          Column(
            children: [
              Container(
                width: 34,
                height: 34,
                decoration: const BoxDecoration(
                  color: Color(0xFFFFEDE3),
                  shape: BoxShape.circle,
                ),
                child: Center(
                  child: Text(
                    '$number',
                    style: const TextStyle(
                      color: Color(0xFFEA580C),
                      fontWeight: FontWeight.w900,
                      fontSize: 12,
                    ),
                  ),
                ),
              ),
              if (!isLast)
                Container(
                  width: 2,
                  height: 28,
                  color: const Color(0xFFFFE0CF),
                ),
            ],
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment:
                  CrossAxisAlignment.start,
              children: [
                Text(
                  title,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w800,
                  ),
                ),
                const SizedBox(height: 4),
                Text(
                  description,
                  style: const TextStyle(
                    color: Color(0xFF6B7280),
                    fontSize: 12,
                    height: 1.5,
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _workedExample({
    required int index,
    required dynamic example,
  }) {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.only(
        bottom: index == 1 ? 0 : 14,
      ),
      padding: const EdgeInsets.all(15),
      decoration: BoxDecoration(
        color: const Color(0xFFF8FAFF),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: const Color(0xFFE0E7FF),
        ),
      ),
      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          Text(
            'Example $index',
            style: const TextStyle(
              color: Color(0xFF4338CA),
              fontWeight: FontWeight.w900,
              fontSize: 11,
            ),
          ),
          const SizedBox(height: 9),
          Text(
            example.question,
            style: const TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w800,
              height: 1.45,
            ),
          ),
          const SizedBox(height: 12),
          for (int i = 0;
              i < example.steps.length;
              i++)
            Padding(
              padding:
                  const EdgeInsets.only(bottom: 7),
              child: Row(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [
                  Text(
                    '${i + 1}.',
                    style: const TextStyle(
                      color: Color(0xFF4F46E5),
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  const SizedBox(width: 7),
                  Expanded(
                    child: Text(
                      example.steps[i],
                      style: const TextStyle(
                        color: Color(0xFF4B5563),
                        fontSize: 12,
                        height: 1.45,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          const SizedBox(height: 7),
          Container(
            width: double.infinity,
            padding: const EdgeInsets.all(12),
            decoration: BoxDecoration(
              color: const Color(0xFFEFF6FF),
              borderRadius:
                  BorderRadius.circular(12),
            ),
            child: Text(
              'Answer: ${example.answer}',
              style: const TextStyle(
                color: Color(0xFF1D4ED8),
                fontSize: 12,
                fontWeight: FontWeight.w800,
                height: 1.45,
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _questionGroup({
    required String title,
    required List<String> questions,
    required Color color,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: color.withOpacity(0.055),
        borderRadius: BorderRadius.circular(15),
      ),
      child: Column(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          Text(
            title,
            style: TextStyle(
              color: color,
              fontSize: 13,
              fontWeight: FontWeight.w900,
            ),
          ),
          const SizedBox(height: 10),
          for (int i = 0;
              i < questions.length;
              i++)
            Padding(
              padding:
                  const EdgeInsets.only(bottom: 8),
              child: Row(
                crossAxisAlignment:
                    CrossAxisAlignment.start,
                children: [
                  Container(
                    width: 22,
                    height: 22,
                    decoration: BoxDecoration(
                      color: color.withOpacity(0.10),
                      shape: BoxShape.circle,
                    ),
                    child: Center(
                      child: Text(
                        '${i + 1}',
                        style: TextStyle(
                          color: color,
                          fontSize: 9,
                          fontWeight:
                              FontWeight.w900,
                        ),
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                  Expanded(
                    child: Text(
                      questions[i],
                      style: const TextStyle(
                        color: Color(0xFF4B5563),
                        fontSize: 12,
                        height: 1.45,
                      ),
                    ),
                  ),
                ],
              ),
            ),
        ],
      ),
    );
  }

  Widget _bulletItem({
    required IconData icon,
    required String text,
    required Color color,
  }) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 10),
      child: Row(
        crossAxisAlignment:
            CrossAxisAlignment.start,
        children: [
          Icon(
            icon,
            color: color,
            size: 17,
          ),
          const SizedBox(width: 8),
          Expanded(
            child: Text(
              text,
              style: const TextStyle(
                color: Color(0xFF4B5563),
                fontSize: 12,
                height: 1.5,
              ),
            ),
          ),
        ],
      ),
    );
  }
}