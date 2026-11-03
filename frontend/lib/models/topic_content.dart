class TopicContent {
  final String topicId;
  final String subject;
  final String unit;
  final String topic;

  final String objective;
  final String explanation;

  final List<ContentPoint> keyConcepts;
  final List<DefinitionItem> definitions;
  final List<FormulaItem> formulas;
  final List<StepItem> steps;
  final List<WorkedExample> workedExamples;

  final List<String> applications;
  final List<String> commonMistakes;
  final List<String> importantTerms;

  final ExamQuestionGroup examQuestions;
  final List<String> quickRevision;

  const TopicContent({
    required this.topicId,
    required this.subject,
    required this.unit,
    required this.topic,
    required this.objective,
    required this.explanation,
    required this.keyConcepts,
    required this.definitions,
    required this.formulas,
    required this.steps,
    required this.workedExamples,
    required this.applications,
    required this.commonMistakes,
    required this.importantTerms,
    required this.examQuestions,
    required this.quickRevision,
  });
}

class ContentPoint {
  final String title;
  final String description;

  const ContentPoint({
    required this.title,
    required this.description,
  });
}

class DefinitionItem {
  final String term;
  final String definition;

  const DefinitionItem({
    required this.term,
    required this.definition,
  });
}

class FormulaItem {
  final String name;
  final String formula;
  final String explanation;

  const FormulaItem({
    required this.name,
    required this.formula,
    required this.explanation,
  });
}

class StepItem {
  final int number;
  final String title;
  final String description;

  const StepItem({
    required this.number,
    required this.title,
    required this.description,
  });
}

class WorkedExample {
  final String question;
  final List<String> steps;
  final String answer;

  const WorkedExample({
    required this.question,
    required this.steps,
    required this.answer,
  });
}

class ExamQuestionGroup {
  final List<String> oneMark;
  final List<String> twoMark;
  final List<String> threeMark;
  final List<String> fiveMark;

  const ExamQuestionGroup({
    required this.oneMark,
    required this.twoMark,
    required this.threeMark,
    required this.fiveMark,
  });
}