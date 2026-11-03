class GameQuestion {
  final String id;
  final String subject;
  final String question;
  final List<String> options;
  final int correctAnswerIndex;
  final String explanation;

  const GameQuestion({
    required this.id,
    required this.subject,
    required this.question,
    required this.options,
    required this.correctAnswerIndex,
    required this.explanation,
  });
}