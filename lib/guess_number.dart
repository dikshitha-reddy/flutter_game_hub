import 'dart:math';
import 'package:flutter/material.dart';

class GuessNumberPage extends StatefulWidget {
  @override
  _GuessNumberPageState createState() => _GuessNumberPageState();
}

class _GuessNumberPageState extends State<GuessNumberPage> {
  final TextEditingController _controller = TextEditingController();
  late int targetNumber;
  String feedback = '';
  int attempts = 0;

  @override
  void initState() {
    super.initState();
    resetGame();
  }

  void resetGame() {
    targetNumber = Random().nextInt(100) + 1;
    attempts = 0;
    feedback = 'Guess a number between 1 and 100';
    _controller.clear();
  }

  void checkGuess() {
    int guess = int.tryParse(_controller.text) ?? 0;
    setState(() {
      attempts++;
      if (guess == targetNumber) {
        feedback = '🎉 Correct! You guessed in $attempts tries.';
      } else if (guess < targetNumber) {
        feedback = 'Too low! Try again.';
      } else {
        feedback = 'Too high! Try again.';
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Guess the Number')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            Text(feedback, style: TextStyle(fontSize: 20)),
            TextField(
              controller: _controller,
              keyboardType: TextInputType.number,
              decoration: InputDecoration(labelText: 'Your Guess'),
            ),
            SizedBox(height: 10),
            ElevatedButton(onPressed: checkGuess, child: Text('Submit')),
            ElevatedButton(onPressed: resetGame, child: Text('Reset')),
          ],
        ),
      ),
    );
  }
}
