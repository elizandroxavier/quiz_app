import 'package:material_ui/material_ui.dart';
import 'package:provider/provider.dart';

import '../providers/quiz_provider.dart';
import 'quiz.dart';
import '../theme/app_colors.dart';

class Result extends StatelessWidget {
  const Result({super.key});

  @override
  Widget build(BuildContext context) {
    final quiz = context.watch<QuizProvider>();
    final colors = Theme.of(context).colorScheme;
    final percentagem = (quiz.score / quiz.total * 100).round();

    String mensagem;

    if (percentagem >= 80) {
      mensagem = "Excelente";
    } else if (percentagem >= 50) {
      mensagem = "Bom trabalho";
    } else {
      mensagem = "Esforça-te mais!";
    }

    return Scaffold(
      body: SafeArea(
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 400),
            child: Padding(
              padding: const EdgeInsets.all(24),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                crossAxisAlignment: CrossAxisAlignment.stretch,

                children: [
                  const Text(
                    'Resultado do Quiz',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 16),
                  Text(
                    '${quiz.score}/${quiz.total}',
                    textAlign: TextAlign.center,
                    style: TextStyle(
                      fontSize: 64,
                      fontWeight: FontWeight.bold,
                      color: colors.primary,
                    ),
                  ),
                  const SizedBox(height: 18),
                  Text(
                    '$percentagem% de acertos',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 16, color: colors.outline),
                  ),
                  const SizedBox(height: 8),
                  Text(
                    mensagem,
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
                  ),
                  const SizedBox(height: 48),
                  Row(
                    children: [
                      Expanded(
                        child: _CartaoResultado(
                          titulo: 'Certas',
                          valor: quiz.score,
                          cor: AppColors.acerto,
                          icone: Icons.check_circle,
                        ),
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: _CartaoResultado(
                          titulo: 'Erradas',
                          valor: quiz.erradas,
                          cor: AppColors.erro,
                          icone: Icons.cancel,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 48),
                  FilledButton(
                    style: FilledButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                    onPressed: () {
                      context.read<QuizProvider>().reset();
                      Navigator.pushReplacement(
                        context,
                        MaterialPageRoute(builder: (_) => const Quiz()),
                      );
                    },
                    child: const Text(
                      'Voltar a tentar',
                      style: TextStyle(fontSize: 18),
                    ),
                  ),
                  const SizedBox(height: 12),
                  OutlinedButton(
                    style: OutlinedButton.styleFrom(
                      padding: const EdgeInsets.symmetric(vertical: 16),
                    ),
                    onPressed: () {
                      Navigator.popUntil(context, (route) => route.isFirst);
                    },
                    child: const Text(
                      'Voltar ao início',
                      style: TextStyle(fontSize: 18),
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

class _CartaoResultado extends StatelessWidget {
  final String titulo;
  final int valor;
  final Color cor;
  final IconData icone;

  const _CartaoResultado({
    required this.titulo,
    required this.valor,
    required this.cor,
    required this.icone,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: cor.withValues(alpha: .12),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(width: 2, color: cor),
      ),
      child: Column(
        children: [
          Icon(icone, color: cor, size: 32),
          const SizedBox(height: 8),
          Text(
            '$valor',
            style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold, color: cor),
          ),
          Text(titulo, style: TextStyle(color: cor)),
        ],
      ),
    );
  }
}
