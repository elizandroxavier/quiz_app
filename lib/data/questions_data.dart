import '../models/question.dart';

const List<Question> questions = [
  Question(
    text: 'Qual é a linguagem de programação usada no Flutter?',
    options: ['Kotlin', 'Swift', 'Dart', 'Java'],
    correctID: 2,
  ),
  Question(
    text: 'Que empresa criou o Flutter?',
    options: ['Apple', 'Google', 'Microsoft', 'Meta'],
    correctID: 1,
  ),
  Question(
    text: 'No Flutter, quase tudo na interface é um...',
    options: ['Widget', 'Pixel', 'Layout', 'Script'],
    correctID: 0,
  ),
  Question(
    text: 'Qual widget organiza os filhos na vertical?',
    options: ['Row', 'Stack', 'Column', 'Padding'],
    correctID: 2,
  ),
  Question(
    text: 'Qual widget organiza os filhos lado a lado (horizontal)?',
    options: ['Column', 'Row', 'Center', 'Scaffold'],
    correctID: 1,
  ),
  Question(
    text: 'Qual comando cria um projecto novo em Flutter?',
    options: ['flutter start', 'flutter new', 'flutter build', 'flutter create'],
    correctID: 3,
  ),
  Question(
    text: 'Que tecla faz o hot reload no terminal?',
    options: ['r', 'q', 'h', 'c'],
    correctID: 0,
  ),
  Question(
    text: 'Qual widget é usado quando a tela precisa de guardar um estado que muda?',
    options: ['StatelessWidget', 'StatefulWidget', 'MaterialApp', 'Scaffold'],
    correctID: 1,
  ),
  Question(
    text: 'Qual método desenha a interface de um widget?',
    options: ['build', 'initState', 'dispose', 'runApp'],
    correctID: 0,
  ),
  Question(
    text: 'Em que ficheiro se declaram as dependências do projecto?',
    options: ['README.md', 'main.dart', '.gitignore', 'pubspec.yaml'],
    correctID: 3,
  ),
];