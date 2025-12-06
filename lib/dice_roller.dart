import 'package:flutter/material.dart';
import 'package:roll_dice/styled_text.dart';
import 'dart:math';

final randomizer = Random();

class DiceRoller extends StatefulWidget {
  const DiceRoller({super.key});
  @override
  State<DiceRoller> createState() {
    return _DiceRollerState();
  }
}

class _DiceRollerState extends State<DiceRoller> {
  var activeDiceImage = 'assets/images/dice-1.png';
  void rolldice() {
    int a;
    setState(() {
      a = randomizer.nextInt(6) + 1;
      activeDiceImage = 'assets/images/dice-$a.png';
    });
  }

  @override
  Widget build(context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Image.asset(activeDiceImage, width: 200),
        TextButton(onPressed: rolldice, child: StyledText('Roll Dice')),
      ],
    );
  }
}
