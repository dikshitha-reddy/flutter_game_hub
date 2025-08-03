import 'package:flutter/material.dart';
import 'dart:math';

class MathQuizPage extends StatefulWidget {
  @override
  _MathQuizPageState createState() => _MathQuizPageState();
}

class _MathQuizPageState extends State<MathQuizPage> {
  late int num1, num2, answer;
  final TextEditingController controller = TextEditingController();

  @override
  void initState() {
    super.initState();
    _generateQuestion();
  }

  void _generateQuestion() {
    final rand = Random();
    num1 = rand.nextInt(20);
    num2 = rand.nextInt(20);
    answer = num1 + num2;
  }

  void _checkAnswer() {
    if (int.tryParse(controller.text) == answer) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text("Correct!")));
      controller.clear();
      setState(() => _generateQuestion());
    } else {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text("Wrong!")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("➕ Math Quiz")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            Text("What is $num1 + $num2?", style: TextStyle(fontSize: 24)),
            TextField(
                controller: controller, keyboardType: TextInputType.number),
            ElevatedButton(onPressed: _checkAnswer, child: Text("Check"))
          ],
        ),
      ),
    );
  }
}
