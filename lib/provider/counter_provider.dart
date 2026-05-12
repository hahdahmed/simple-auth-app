import 'package:flutter/material.dart';

class CounterProvider extends ChangeNotifier {
  int counter = 0;

  void increament() {
    counter++;
    notifyListeners();
  }

  void decremnt() {
    counter--;
    notifyListeners();
  }
}
