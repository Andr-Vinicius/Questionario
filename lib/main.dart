import 'package:flutter/material.dart';
import 'package:questionario/questionario.dart';
import 'package:questionario/resultado.dart';

main() => runApp(QuestionarioApp());

class _QuestionarioAppState extends State<QuestionarioApp> {
  var _selectedQuestion = 0;
  var _totalScore = 0;
  final _questions = const [
    {
      'text': 'Qual é a sua cor favorita?',
      'answers': [
        {'text': 'Preto', 'score': 0},
        {'text': 'Vermelho', 'score': 0},
        {'text': 'Verde', 'score': 1},
        {'text': 'Azul', 'score': 1},
      ],
    },
    {
      'text': 'Qual é o seu personagem favorito de Star Wars?',
      'answers': [
        {'text': 'Luke', 'score': 1},
        {'text': 'Darth Vader', 'score': 1},
        {'text': 'Han Solo', 'score': 0},
        {'text': 'Darth Maul', 'score': 0},
      ],
    },
    {
      'text': 'Qual é o seu filme favorito da saga original?',
      'answers': [
        {'text': 'A New Hope', 'score': 1},
        {'text': 'The Empire Strikes Back', 'score': 0},
        {'text': 'Return of the Jedi', 'score': 1},
      ],
    },
  ];

  // Ideal é criar o método dentro da classe
  void _responseButton(int score) {
    if (hasQuestion) {
      setState(() {
        _selectedQuestion++;
        _totalScore += score;
      });
    }
  }

  void _restart() {
    setState(() {
      _selectedQuestion = 0;
      _totalScore = 0;
    });
  }

  bool get hasQuestion {
    return _selectedQuestion < _questions.length;
  }

  @override
  Widget build(BuildContext context) {
    // Widget filho
    return MaterialApp(
      // Rota inicial do aplicativo
      home: Scaffold(
        appBar: AppBar(
          title: Text('Jedi ou Sith?', style: TextStyle(color: Colors.white),),
          backgroundColor: Color(0xFF0D8AA6),
        ),
        body: Container(
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets/images/fundo.jpg'),
              fit: BoxFit.cover,
            ),
          ),
          child: hasQuestion
              ? Questionario(
                  selectedQuestion: _selectedQuestion,
                  questions: _questions,
                  responseButton: _responseButton,
                )
              : Resultado(_totalScore, _restart),
        ),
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
