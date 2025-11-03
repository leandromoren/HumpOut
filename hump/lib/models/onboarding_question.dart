enum QuestionType { SLIDER, SELECTION_GRID, INPUT_FIELD, SINGLE_CHOICE }

class OnboardingQuestion {
  final String title;
  final String? subtitle;
  final String? imagePath;
  final QuestionType type;
  final String question;
  final List<dynamic> options;

  OnboardingQuestion({
    required this.title,
    this.subtitle,
    this.imagePath,
    required this.type,
    required this.question,
    this.options = const [],
  });
}