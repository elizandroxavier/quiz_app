class Question {
  final String text;
  final List<String> options;
  final int correctID;

  const Question({
    required this.text,
    required this.options,
    required this.correctID,
  });

  Question embaralhada() {
    final certa = options[correctID];
    final novas = List.of(options)..shuffle();
    return Question(
      text: text,
      options: novas,
      correctID: novas.indexOf(certa),
    );
  }
}