import 'package:flutter/material.dart';

class ContainerColor extends ChangeNotifier {
  Color _containerColor = Colors.red;

  Color get containerColor => _containerColor;

  void changeColor() {
    if (_containerColor == Colors.red) {
      _containerColor = Colors.blue;
    } else {
      _containerColor = Colors.red;
    }

    notifyListeners();
  }
}
