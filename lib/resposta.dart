import 'package:flutter/material.dart';

class Resposta extends StatelessWidget {
  final String text;
  final void Function() onPressed;

  Resposta(this.text, this.onPressed);

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      margin: EdgeInsets.all(10),
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Color(0xFF0D8AA6),
        ),
        onPressed: onPressed,
        child:
        Text(text, style: TextStyle(fontSize: 18, color: Colors.white),),
      ),
    );
  }
}
