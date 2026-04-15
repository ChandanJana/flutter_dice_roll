import 'package:flutter/material.dart';
import 'package:test_flutter/custom_widget.dart';

// main() is the entry point of the Dart application. It is where the execution starts.
// it exeutes automatically when the app is launched. It is a required function in every Dart application.
void main() {
  // runApp() is the entry point of the Flutter application. It takes a Widget and makes it the root of the widget tree.
  // It tells flutter what to display on the screen.
  runApp(
    // MaterialApp is a widget that wraps a number of widgets that are commonly required for material design applications.
    // It is a convenience widget that provides a lot of functionality out of the box, such as navigation, theming, and localization.
    MaterialApp(
      // home is the default route of the app. It is the first screen that is displayed when the app is launched.
      home: Scaffold(
        body: CustomWidget(
          colors: [Colors.orangeAccent, Colors.white, Colors.green],
        ),
      ),
      debugShowCheckedModeBanner: false,
    ),
  );
}
