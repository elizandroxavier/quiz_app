import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../providers/quiz_provider.dart';
import 'result.dart';
import '../theme/app_colors.dart';
import '../widgets/animacao_entrada.dart';


class Quiz extends StatelessWidget {
  const Quiz({super.key});

  @override
  Widget build(BuildContext context) {
    final quiz = context.watch<QuizProvider>();
    final question = quiz.perguntaActual;
    final colors = Theme.of(context).colorScheme;

    return Scaffold(
      appBar: AppBar(title: const Text('Quiz Geral')),
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 500),
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: EntradaAnimada(
                key: ValueKey('progresso-${quiz.currentIndex}'),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      'Pergunta ${quiz.currentIndex + 1} de ${quiz.total}',
                      style: TextStyle(fontSize: 14, color: colors.outline),
                    ),
                    const SizedBox(height: 8),
                    LinearProgressIndicator(
                      value: (quiz.currentIndex + 1) / quiz.total,
                      minHeight: 8,
                      borderRadius: BorderRadius.circular(4),
                    ),
                    const SizedBox(height: 24),
                    EntradaAnimada(
                      key: ValueKey('pergunta-${quiz.currentIndex}'),
                      atraso: 100,
                      child: Text(
                        question.text,
                        style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                      ),
                    ),
                    const SizedBox(height: 24),
                    Expanded(
                      child: ListView.separated(
                        itemCount: question.options.length,
                        separatorBuilder: (_, __) => const SizedBox(height: 12),
                        itemBuilder: (context, i) {
                          Color? color;
                          IconData? icon;
                
                          if (quiz.respondida) {
                            if (i == question.correctID) {
                              color = AppColors.acerto;
                              icon = Icons.check_circle;
                            } else if (i == quiz.selectedIndex) {
                              color = AppColors.erro;
                              icon = Icons.cancel;
                            }
                          }
                          return EntradaAnimada(
                            key: ValueKey('opcao-${quiz.currentIndex}-$i'),
                            atraso: 200 + i * 100,
                            child: OutlinedButton(
                              style: OutlinedButton.styleFrom(
                                padding: const EdgeInsets.all(16),
                                alignment: Alignment.centerLeft,
                                foregroundColor: color,
                                backgroundColor: color?.withValues(alpha: 0.12),
                                side: BorderSide(
                                  color: color ?? colors.outline,
                                  width: color != null ? 2 : 1,
                                ),
                              ),
                              onPressed: () => quiz.escolherResposta(i),
                              child: Row(
                                children: [
                                  Expanded(
                                    child: Text(
                                      '${String.fromCharCode(65 + i)}.  ${question.options[i]}',
                                      style: const TextStyle(fontSize: 16),
                                    ),
                                  ),
                                  if (icon != null) Icon(icon),
                                ],
                              ),
                            ),
                          );
                        },
                      ),
                    ),
                    const SizedBox(height: 16),
                    FilledButton(
                      style: FilledButton.styleFrom(
                        padding: const EdgeInsets.symmetric(vertical: 16),
                      ),
                      onPressed: quiz.respondida
                          ? () {
                              if (quiz.isLast) {
                                Navigator.pushReplacement(
                                  context,
                                  MaterialPageRoute(builder: (_) => const Result()),
                                );
                              } else {
                                quiz.next();
                              }
                            }
                          : null,
                      child: Text(
                        quiz.isLast ? 'Ver resultado' : 'Próxima',
                        style: const TextStyle(fontSize: 18),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
