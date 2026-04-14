import 'package:flutter/material.dart';

class Resultado extends StatelessWidget {

  Resultado(this.pontuacao);

  final int pontuacao;


  @override
  Widget build(BuildContext context) {
    return Center(
      child: pontuacao > 2
          ? Text("Jedi", style: TextStyle(fontSize: 28),)
          : Text("Sith", style: TextStyle(fontSize: 28),),
    );
  }
}