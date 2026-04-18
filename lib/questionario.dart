import 'package:flutter/material.dart';
import 'package:questionario/questao.dart';
import 'package:questionario/resposta.dart';

class Questionario extends StatelessWidget {
  final int selectedQuestion;
  final List<Map<String, Object>> questions;
  final void Function(int) responseButton;

  bool get hasQuestion {
    return selectedQuestion < questions.length;
  }

  const Questionario({
    super.key,
    required this.selectedQuestion,
    required this.questions,
    required this.responseButton,
  });

  @override
  Widget build(BuildContext context) {

    // Abordagem mais declarativa
  List<Map<String, Object>>? respostas = hasQuestion
        ? questions[selectedQuestion]['answers'] as List<Map<String, Object>>
        : null;

    return Column(
      children: [
        Questao(questions[selectedQuestion]['text'] as String),
        // RaisedButton foi substituído por ElevatedButton
        ...respostas?.map((resposta) => Resposta(resposta['text'] as String, () => responseButton(resposta['score'] as int))).toList() ?? [],
      ],
    );
  }
}
