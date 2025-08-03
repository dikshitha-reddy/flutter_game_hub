import 'dart:async';
import 'package:flutter/material.dart';

class MemoryMatchPage extends StatefulWidget {
  const MemoryMatchPage({super.key});

  @override
  State<MemoryMatchPage> createState() => _MemoryMatchPageState();
}

class _MemoryMatchPageState extends State<MemoryMatchPage> {
  List<String> emojis = ['🍎', '🍌', '🍇', '🍓', '🍍', '🥝'];
  List<String> displayEmojis = [];
  List<bool> revealed = [];
  int? firstIndex;
  bool isBusy = false;

  @override
  void initState() {
    super.initState();
    resetGame();
  }

  void resetGame() {
    final items = List<String>.from(emojis + emojis);
    items.shuffle();
    setState(() {
      displayEmojis = items;
      revealed = List<bool>.filled(displayEmojis.length, false);
      firstIndex = null;
      isBusy = false;
    });
  }

  void onTap(int index) async {
    if (isBusy || revealed[index]) return;

    setState(() => revealed[index] = true);

    if (firstIndex == null) {
      firstIndex = index;
    } else {
      if (displayEmojis[firstIndex!] != displayEmojis[index]) {
        isBusy = true;
        await Future.delayed(Duration(seconds: 1));
        setState(() {
          revealed[firstIndex!] = false;
          revealed[index] = false;
          firstIndex = null;
          isBusy = false;
        });
      } else {
        firstIndex = null;
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    int matchedCount = revealed.where((r) => r).length;

    return Scaffold(
      appBar: AppBar(title: Text('Memory Match')),
      body: Column(
        children: [
          SizedBox(height: 20),
          Text('Match the emojis!', style: TextStyle(fontSize: 22)),
          SizedBox(height: 20),
          Expanded(
            child: GridView.builder(
              padding: EdgeInsets.all(16),
              itemCount: displayEmojis.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 4,
                crossAxisSpacing: 10,
                mainAxisSpacing: 10,
              ),
              itemBuilder: (_, index) {
                return GestureDetector(
                  onTap: () => onTap(index),
                  child: Container(
                    decoration: BoxDecoration(
                      color: Colors.teal,
                      borderRadius: BorderRadius.circular(12),
                    ),
                    child: Center(
                      child: Text(
                        revealed[index] ? displayEmojis[index] : '?',
                        style: TextStyle(fontSize: 28, color: Colors.white),
                      ),
                    ),
                  ),
                );
              },
            ),
          ),
          if (matchedCount == displayEmojis.length)
            Padding(
              padding: const EdgeInsets.all(16.0),
              child: Column(
                children: [
                  Text('You won!', style: TextStyle(fontSize: 24)),
                  ElevatedButton(
                    onPressed: resetGame,
                    child: Text('Play Again'),
                  ),
                ],
              ),
            )
        ],
      ),
    );
  }
}
