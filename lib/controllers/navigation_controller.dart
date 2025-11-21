import 'package:flutter/material.dart';

class NavigationController extends ChangeNotifier {
  int _currentIndex = 0;

  int get currentIndex => _currentIndex;

  void setCurrentIndex(int index) {
    _currentIndex = index;
    notifyListeners();
  }

  void navigateToHome() {
    _currentIndex = 0;
    notifyListeners();
  }

  void navigateToProducts() {
    _currentIndex = 1;
    notifyListeners();
  }

  void navigateToServices() {
    _currentIndex = 2;
    notifyListeners();
  }

  void navigateToProfile() {
    _currentIndex = 3;
    notifyListeners();
  }
}
