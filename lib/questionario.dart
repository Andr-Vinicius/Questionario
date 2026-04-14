import 'package:flutter/material.dart';
import 'package:questionario/questao.dart';
import 'package:questionario/resposta.dart';

class Questionario extends StatelessWidget {
  final int perguntaSelecionada;
  final List<Map<String, Object>> perguntas;
  final void Function(int) responseButton;

  bool get existePergunta {
    return perguntaSelecionada < perguntas.length;
  }

  const Questionario({
    super.key,
    required this.perguntaSelecionada,
    required this.perguntas,
    required this.responseButton,
  });

  @override
  Widget build(BuildContext context) {

    // Abordagem mais declarativa
  List<Map<String, Object>>? respostas = existePergunta
        ? perguntas[perguntaSelecionada]['respostas'] as List<Map<String, Object>>
        : null;

    return Column(
      children: [
        Questao(perguntas[perguntaSelecionada]['texto'] as String),
        // RaisedButton foi substituído por ElevatedButton
        ...respostas?.map((resposta) => Resposta(resposta['texto'] as String, () => responseButton(resposta['pontuacao'] as int))).toList() ?? [],
      ],
    );
  }
}
