import 'package:material_ui/material_ui.dart';
import 'package:quiz_app/providers/theme_provider.dart';
import 'package:quiz_app/quiz_app.dart';
import 'package:provider/provider.dart';
import 'providers/quiz_provider.dart';

void main() {
  runApp(
    MultiProvider(
      providers: [
        ChangeNotifierProvider(create: (_) => QuizProvider()),
        ChangeNotifierProvider(create: (_) => ThemeProvider()),
      ],
      child: const QuizApp(),
    ),
  );
}


