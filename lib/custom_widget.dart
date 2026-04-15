import 'package:flutter/material.dart';
import 'package:test_flutter/dice_roller.dart';

var startAlignment = Alignment.topCenter;
var endAlignment = Alignment.bottomRight;

class CustomWidget extends StatelessWidget {
  // Default constructor of the CustomWidget class. It takes a list of colors as a parameter and initializes the colors variable.
  //const CustomWidget({key}) : super(key: key); // equivalent to CustomWidget({super.key});
  // if we want to pass some parameters to the widget, we can use the constructor to initialize the variables.
  // by default, the name argument is optional, but we can make it mandatory by using the required keyword.
  CustomWidget({super.key, required this.colors});

  // Name
  // if we want to have multiple constructors, we can use named constructors. We can have as many named constructors as we want.
  // here we have a named constructor withColors, which takes a list of colors as a parameter.
  CustomWidget.withColors(this.colors, {super.key});
  final List<Color> colors;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        gradient: LinearGradient(
          colors: colors,
          begin: startAlignment,
          end: endAlignment,
        ),
      ),
      child: Center(child: DiceRoller()),
    );
  }
}
