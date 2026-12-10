import '../models/question.dart';

const List<Question> questions = [
  Question(
    text: 'Qual é a Capital de Angola?', 
    options: ['Huambo','Benguela','Cabinda','Luanda'], 
    correctID: 3,
    ),
  Question(
    text: 'Em que ano Angola se tornou Independente?', 
    options: ['1966','1975','1985','1974'], 
    correctID: 1,
  ),
  Question(
    text: 'Qual a fórmula química da água?', 
    options: ['CO2', 'H2O', 'O2', 'NaCl'], 
    correctID: 1,
  ),
  Question(
    text: 'Quantos lados tem um hexágono?',
    options: ['6', '5', '7', '8'],
    correctID: 0,
  ),
  Question(
    text: 'Qual é o planeta mais próximo do Sol?',
    options: ['Mercúrio', 'Vénus', 'Terra', 'Marte'],
    correctID: 0,
  ),
];
