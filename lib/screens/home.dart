import 'package:material_ui/material_ui.dart';

import '../data/questions_data.dart';
import 'quiz.dart';
import 'package:provider/provider.dart';
import '../providers/quiz_provider.dart';
import '../providers/theme_provider.dart';

class homeScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.transparent,
        actions: [
          IconButton(
            onPressed: () => context.read<ThemeProvider>().alternar(),
            icon: Icon(
               context.watch<ThemeProvider>().escuro ? Icons.light_mode : Icons.dark_mode,
            ),
          ),
        ],
      ),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 400),
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                children: [
                  Icon(
                    Icons.lightbulb_outline,
                    size: 96,
                    color: colors.primary,
                  ),
                  const SizedBox(height: 24),
                  const Text(
                    'Quiz de Conhecimento Geral',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 26, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 12),
                  Text(
                    '${questions.length} perguntas',
                    style: TextStyle(fontSize: 16, color: colors.outline),
                  ),
                  const SizedBox(height: 48),
                  SizedBox(
                    width: double.infinity,
                    child: FilledButton(
                      style: FilledButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                      onPressed: () {
                        context.read<QuizProvider>().reset(); 
                        Navigator.push(
                          context,
                          MaterialPageRoute(builder: (_) => Quiz()),
                        );
                      },
                      child: const Text(
                        'Iniciar Quiz',
                        style: TextStyle(fontSize: 16),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
