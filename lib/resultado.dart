import 'package:flutter/material.dart';

class Resultado extends StatelessWidget {
  final int score;
  final void Function() restart;

  Resultado(this.score, this.restart);

  String get result {
    if (score < 2) {
      return "Você é um Sith!";
    } else {
      return "Você é um Jedi!";
    }
  }

  String get path {
    if (score < 2) {
      return "assets/images/sith.jpeg";
    } else {
      return "assets/images/jedi.png";
    }
  }

  @override
  Widget build(BuildContext context) {
    return Column(
        mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Image.asset(path, width: 200, height: 200,),
        Center(
          child: 
          Text(result, style: TextStyle(fontSize: 32, color: Colors.white))),
        // FlatButton foi substituído por TextButton
        TextButton(onPressed: restart, child: Text('Reiniciar?', style: TextStyle(color: Colors.white),))
      ],
    );
  }
}
