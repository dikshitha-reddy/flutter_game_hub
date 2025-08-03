import 'package:flutter/material.dart';

class QuizGamePage extends StatefulWidget {
  const QuizGamePage({super.key});

  @override
  _QuizGamePageState createState() => _QuizGamePageState();
}

class _QuizGamePageState extends State<QuizGamePage> {
  int _currentQuestion = 0;
  int _score = 0;

  final List<Map<String, dynamic>> _questions = [
    {
      'question': 'What is the capital of France?',
      'options': ['Berlin', 'London', 'Paris', 'Rome'],
      'answer': 'Paris'
    },
    {
      'question': 'Who developed Flutter?',
      'options': ['Apple', 'Microsoft', 'Facebook', 'Google'],
      'answer': 'Google'
    },
    {
      'question': 'How many continents are there?',
      'options': ['5', '6', '7', '8'],
      'answer': '7'
    },
  ];

  void _checkAnswer(String selected) {
    if (selected == _questions[_currentQuestion]['answer']) {
      _score++;
    }
    setState(() {
      _currentQuestion++;
    });
  }

  void _resetQuiz() {
    setState(() {
      _score = 0;
      _currentQuestion = 0;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Quiz Game')),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: _currentQuestion < _questions.length
            ? Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    _questions[_currentQuestion]['question'],
                    style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
                  ),
                  SizedBox(height: 20),
                  ..._questions[_currentQuestion]['options']
                      .map<Widget>((option) {
                    return ElevatedButton(
                      onPressed: () => _checkAnswer(option),
                      child: Text(option),
                    );
                  }).toList(),
                ],
              )
            : Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text('Quiz Finished!',
                        style: TextStyle(
                            fontSize: 24, fontWeight: FontWeight.bold)),
                    Text('Your score: $_score/${_questions.length}',
                        style: TextStyle(fontSize: 20)),
                    SizedBox(height: 20),
                    ElevatedButton(
                      onPressed: _resetQuiz,
                      child: Text('Restart Quiz'),
                    ),
                  ],
                ),
              ),
      ),
    );
  }
}
