import 'package:flutter/material.dart';

class StyledText extends StatelessWidget {
  // const StyledText(String outputText, {super.key}): this.outputText1 = outputText;
  // equivalent to the above line is:
  // class variable name and parameter name must be same, so we can use this keyword to refer the value to the instance variable.
  // By default, the posional parameter is required, so we don't need to use the required keyword, here outputText is positional argument and
  // key is named argument. name arguments by default are optional. To make them required, we use the required keyword.
  const StyledText(this.outputText, {super.key});

  final String outputText;
  @override
  Widget build(BuildContext context) {
    return Text(
      outputText,
      style: TextStyle(
        color: Color.fromARGB(255, 33, 40, 243),
        fontSize: 24,
        fontWeight: FontWeight.bold,
      ),
    );
  }
}
