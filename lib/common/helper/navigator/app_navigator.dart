//THIS FILE IS USED TO NAVIGATE BETWEEN PAGES

import 'package:flutter/material.dart';

class AppNavigator {

  //Navigator.pushReplacement is used to replace the current route into the stack...
  //and removes the previous route from the stack.
  static void pushReplacement(BuildContext context,Widget widget) {
    Navigator.pushReplacement(
      context,
      MaterialPageRoute(builder: (context) => widget)
    );
  }

  static void push(BuildContext context,Widget widget) {
    Navigator.push(
      context,
      MaterialPageRoute(builder: (context) => widget)
    );
  }


  //Navigator.pushAndRemoveUntil() is used to push a route into the stack...
  //and iterates through the routes below it, removing them from the stack until a predicate function returns true.
  static void pushAndRemove(BuildContext context,Widget widget) {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => widget),
      (Route<dynamic> route) => false
    );
  }
}