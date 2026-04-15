import 'package:flutter/material.dart';
import 'dart:math';

final randomNo = Random();

class DiceRoller extends StatefulWidget {
  const DiceRoller({super.key});
  @override
  State<DiceRoller> createState() {
    return _DiceRollerState();
  }
}

class _DiceRollerState extends State<DiceRoller> {
  var activeDiceImage = 'assets/images/dice-1.png';
  var currentDiceRoll = 1;

  void rollDice() {
    // setState() is a method that tells the Flutter framework that the internal state of this
    // object has changed in a way that might impact the user interface.
    // It takes a function as a parameter, which is called when the state is updated.
    // When we call setState(), the build() method is called again, and the UI is updated with the new state.
    // It is important to call setState() whenever we want to update the UI, otherwise the changes will not
    // be reflected on the screen.

    setState(() {
      // Radom().nextInt(6) generates a random integer between 0 and 5. By adding 1, 
      // we get a random integer between 1 and 6, which is the range of values for a dice roll.
      currentDiceRoll = randomNo.nextInt(6) + 1;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        Image.asset('assets/images/dice-$currentDiceRoll.png', width: 200),
        // SizedBox is a widget that takes up space in the layout. It is used to create space between widgets.
        SizedBox(height: 16),
        TextButton(
          //here we can user (){} is an anonymous function, which is a function without a name.
          //It is also called a lambda function. It is used when we want to pass a function as
          // a parameter to another function.
          // Here we use the rollDice function as a callback function, which is called when the button is pressed.
          onPressed: rollDice,
          style: TextButton.styleFrom(
            backgroundColor: Colors.white,
            foregroundColor: Colors.black,
            padding: const EdgeInsets.symmetric(horizontal: 24, vertical: 12),
          ),
          child: const Text('Roll dice'),
        ),
      ],
    );
  }
}
