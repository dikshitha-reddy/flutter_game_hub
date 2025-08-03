import 'package:flutter/material.dart';
import 'tictactoe.dart';
import 'rock_paper_scissors.dart';
import 'guess_number.dart';
import 'memory_match.dart';
import 'quiz_game.dart';
import 'word_scramble.dart';
import 'math_quiz.dart';
import 'hangman.dart';
import 'sliding_puzzle.dart';
import 'color_match.dart';

void main() => runApp(MyApp());

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Mini Game Hub',
      theme: ThemeData(primarySwatch: Colors.deepPurple),
      home: HomePage(),
      debugShowCheckedModeBanner: false,
    );
  }
}

class HomePage extends StatelessWidget {
  Widget appButton(BuildContext context, String label, Widget page) {
    return ElevatedButton(
      onPressed: () =>
          Navigator.push(context, MaterialPageRoute(builder: (_) => page)),
      style: ElevatedButton.styleFrom(
        padding: EdgeInsets.symmetric(horizontal: 24, vertical: 16),
        textStyle: TextStyle(fontSize: 18),
      ),
      child: Text(label),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('🎮 ANDROID GAME HUB')),
      body: Center(
        child: ListView(
          padding: EdgeInsets.all(20),
          children: [
            appButton(context, '❌ Tic Tac Toe', TicTacToePage()),
            SizedBox(height: 12),
            appButton(
                context, '🪨 Rock Paper Scissors', RockPaperScissorsPage()),
            SizedBox(height: 12),
            appButton(context, '🎯 Guess the Number', GuessNumberPage()),
            SizedBox(height: 12),
            appButton(context, '🧠 Memory Match', MemoryMatchPage()),
            SizedBox(height: 12),
            appButton(context, '❓ Quiz Game', QuizGamePage()),
            SizedBox(height: 12),
            appButton(context, '🔤 Word Scramble', WordScramblePage()),
            SizedBox(height: 12),
            appButton(context, '➕ Math Quiz', MathQuizPage()),
            SizedBox(height: 12),
            appButton(context, '👨‍🏫 Hangman', HangmanPage()),
            SizedBox(height: 12),
            appButton(context, '🧩 Sliding Puzzle', SlidingPuzzlePage()),
            SizedBox(height: 12),
            appButton(context, '🎨 Color Match', ColorMatchPage()),
          ],
        ),
      ),
    );
  }
}
