class Question {
  final String text;
  final List<String> options;
  final int correctID;

  const Question({
    required this.text,
    required this.options,
    required this.correctID,
  });
}
