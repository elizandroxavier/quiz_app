import 'package:flutter/foundation.dart';
import '../data/questions_data.dart';
import '../models/question.dart';

class QuizProvider extends ChangeNotifier {
  List<Question> _perguntas = _sortear();

  int _currentIndex = 0;
  int? _selectedIndex;
  int _score = 0;

  static List<Question> _sortear() {
    final lista = List.of(questions)..shuffle();
    return lista.map((q) => q.embaralhada()).toList();
  }

  int get currentIndex => _currentIndex;
  int? get selectedIndex => _selectedIndex;
  int get score => _score;
  int get total => _perguntas.length;
  int get erradas => total - _score;
  bool get respondida => _selectedIndex != null;
  bool get isLast => _currentIndex == total - 1;
  Question get perguntaActual => _perguntas[_currentIndex];

  void escolherResposta(int index) {
    if (respondida) return;
    _selectedIndex = index;
    if (index == perguntaActual.correctID) _score++;
    notifyListeners();
  }

  void next() {
    if (isLast) return;
    _currentIndex++;
    _selectedIndex = null;
    notifyListeners();
  }

  void reset() {
    _currentIndex = 0;
    _selectedIndex = null;
    _score = 0;
    _perguntas = _sortear();
    notifyListeners();
  }
}