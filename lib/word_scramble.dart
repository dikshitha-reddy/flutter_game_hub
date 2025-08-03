import 'package:flutter/material.dart';
import 'dart:math';

class WordScramblePage extends StatefulWidget {
  @override
  _WordScramblePageState createState() => _WordScramblePageState();
}

class _WordScramblePageState extends State<WordScramblePage> {
  final List<String> words = ["flutter", "widget", "state", "dart", "context"];
  late String originalWord;
  late String scrambledWord;
  final TextEditingController controller = TextEditingController();

  @override
  void initState() {
    super.initState();
    _scrambleWord();
  }

  void _scrambleWord() {
    final rand = Random();
    originalWord = words[rand.nextInt(words.length)];
    List<String> chars = originalWord.split("");
    chars.shuffle();
    scrambledWord = chars.join();
  }

  void _checkWord() {
    if (controller.text.toLowerCase() == originalWord) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text("Correct!")));
      controller.clear();
      setState(() => _scrambleWord());
    } else {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text("Try again.")));
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("🔤 Word Scramble")),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            Text("Scrambled: $scrambledWord", style: TextStyle(fontSize: 24)),
            TextField(
                controller: controller,
                decoration: InputDecoration(hintText: "Guess the word")),
            ElevatedButton(onPressed: _checkWord, child: Text("Submit"))
          ],
        ),
      ),
    );
  }
}
