// lib/providers/splash_provider.dart
import 'package:flutter/material.dart';

class SplashProvider extends ChangeNotifier {
  double _opacity = 0.0;
  double get opacity => _opacity;

  void startAnimation() {
    Future.delayed(const Duration(milliseconds: 500), () {
      _opacity = 1.0;
      notifyListeners();
    });
  }
}
