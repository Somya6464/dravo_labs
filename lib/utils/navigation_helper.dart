import 'package:flutter/material.dart';

import '../main.dart';

class NavigationHelper {
  static void navigateTo(BuildContext context, Widget destination) {
    Navigator.push(
        context, MaterialPageRoute(builder: (context) => destination));
  }

  static void navigateWithReplace(BuildContext context, Widget destination) {
    Navigator.pushReplacement(
        context, MaterialPageRoute(builder: (context) => destination));
  }

  static void navigateWithReplaceAll(BuildContext context, Widget destination) {
    Navigator.pushAndRemoveUntil(
      context,
      MaterialPageRoute(builder: (context) => destination),
      (Route<dynamic> route) => false,
    );
  }
  static void removeKeyboard({BuildContext? context}) {
    FocusManager.instance.primaryFocus?.unfocus();
    if (context != null) {
      FocusScope.of(context).unfocus();
    } else {
      FocusScope.of(navigatorKey.currentContext!).unfocus();
    }
  }
}
