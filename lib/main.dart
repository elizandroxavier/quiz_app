import 'package:material_ui/material_ui.dart';
import 'package:quiz_app/quiz_app.dart';
import 'package:provider/provider.dart';
import 'providers/quiz_provider.dart';

void main() {
  runApp(
    ChangeNotifierProvider(
      create: (_) => QuizProvider(),
      child: const QuizApp(),
    ),
  );
}


