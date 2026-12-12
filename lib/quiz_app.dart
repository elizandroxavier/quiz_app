import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';
import 'package:quiz_app/providers/theme_provider.dart';
import 'package:quiz_app/theme/app_theme.dart';
import 'screens/home.dart';

class QuizApp extends StatelessWidget {
  const QuizApp({super.key});

  // This widget is the root of your application.
  @override
  Widget build(BuildContext context) {
    final tema = context.watch<ThemeProvider>();

    return MaterialApp(
      title: 'Quiz Interativo sobre o Flutter',
      debugShowCheckedModeBanner: false,
      theme: AppTheme.claro,
      darkTheme: AppTheme.escuro,
      themeMode: tema.mode,
      home: homeScreen(),
    );
  }
}