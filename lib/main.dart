import 'package:flutter/material.dart';
import 'package:questionario/questionario.dart';
import 'package:questionario/resultado.dart';

main() => runApp(QuestionarioApp());

class _QuestionarioAppState extends State<QuestionarioApp> {
  var _perguntaSelecionada = 0;
  var _pontuacaoTotal = 0;
  final _perguntas = const [
    {
      'texto': 'Qual é a sua cor favorita?',
      'respostas': [
        {'texto': 'Preto', 'pontuacao': 0},
        {'texto': 'Vermelho', 'pontuacao': 0},
        {'texto': 'Verde', 'pontuacao': 1},
        {'texto': 'Azul', 'pontuacao': 1},
      ],
    },
    {
      'texto': 'Qual é o seu personagem favorito de Star Wars?',
      'respostas': [
        {'texto': 'Luke', 'pontuacao': 1},
        {'texto': 'Darth Vader', 'pontuacao': 1},
        {'texto': 'Han Solo', 'pontuacao': 0},
        {'texto': 'Darth Maul', 'pontuacao': 0},
      ],
    },
    {
      'texto': 'Qual é o seu filme favorito da saga original?',
      'respostas': [
        {'texto': 'A New Hope', 'pontuacao': 1},
        {'texto': 'The Empire Strikes Back', 'pontuacao': 0},
        {'texto': 'Return of the Jedi', 'pontuacao': 1},
      ],
    },
  ];



  // Ideal é criar o método dentro da classe
  void _responseButton(int pontuacao) {
    setState(() {
      _perguntaSelecionada++;
      _pontuacaoTotal += pontuacao;

    });
  }

  bool get existePergunta {
    return _perguntaSelecionada < _perguntas.length;
  }

  @override
  Widget build(BuildContext context) {

        
    /*for (String resposta in respostas) {
      widgets.add(Resposta(resposta, _responseButton));
    }*/

    // Widget filho
    return MaterialApp(
      // Rota inicial do aplicativo
      home: Scaffold(
        appBar: AppBar(title: Text('Perguntas')),
        body: existePergunta
            ? Questionario(
                perguntaSelecionada: _perguntaSelecionada,
                perguntas: _perguntas,
                responseButton: _responseButton,
              )
            : Resultado(_pontuacaoTotal),
      ),
    );
  }
}

class QuestionarioApp extends StatefulWidget {
  // Widget pai, irá apenas criar o estado
  @override
  _QuestionarioAppState createState() {
    return _QuestionarioAppState();
  }
}
