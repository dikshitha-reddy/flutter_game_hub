import 'dart:math';
import 'package:flutter/material.dart';

class RockPaperScissorsPage extends StatefulWidget {
  @override
  _RockPaperScissorsPageState createState() => _RockPaperScissorsPageState();
}

class _RockPaperScissorsPageState extends State<RockPaperScissorsPage> {
  final List<String> choices = ['Rock', 'Paper', 'Scissors'];
  String result = 'Make your move!';
  String userChoice = '';
  String aiChoice = '';

  void play(String userPick) {
    String aiPick = choices[Random().nextInt(3)];
    String outcome;

    if (userPick == aiPick) {
      outcome = 'It\'s a Draw!';
    } else if ((userPick == 'Rock' && aiPick == 'Scissors') ||
        (userPick == 'Paper' && aiPick == 'Rock') ||
        (userPick == 'Scissors' && aiPick == 'Paper')) {
      outcome = 'You Win!';
    } else {
      outcome = 'You Lose!';
    }

    setState(() {
      userChoice = userPick;
      aiChoice = aiPick;
      result = outcome;
    });
  }

  Widget buildButton(String text) {
    return ElevatedButton(
      onPressed: () => play(text),
      child: Text(text, style: TextStyle(fontSize: 20)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Rock Paper Scissors')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text('You: $userChoice\nAI: $aiChoice',
                style: TextStyle(fontSize: 20)),
            SizedBox(height: 20),
            Text(result, style: TextStyle(fontSize: 24)),
            SizedBox(height: 30),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: choices.map(buildButton).toList(),
            )
          ],
        ),
      ),
    );
  }
}
