import 'dart:math';

import 'package:flutter/material.dart';

class Selectcard extends StatefulWidget {
  const Selectcard({super.key});

  @override
  State<Selectcard> createState() => _SelectCardState();
}

class _SelectCardState extends State<Selectcard> {
  final c = Random();
  String v = "";
  List<String> card = ["♥", "♦", "♠", "♣"];

  void choose() {
    setState(() {
      if (card == "🃏") {
        Text("🃏 The Joker has been found!");
      } else {
        card.shuffle(c);
        card.shuffle(c);
        card.shuffle(c);
      }
    });
  }

  void reset() {
    setState(() {
      v = "❓❓❓";
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        TextButton(
          onPressed: choose,
          child: Text("Select Cards"),
          style: TextButton,
        ),
        TextButton(onPressed: reset, child: Text("Reset")),
      ],
    );
  }
}
