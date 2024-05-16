import 'package:get/get.dart';
import 'package:flutter/material.dart';

class CustomTextFieldController extends GetxController {
  bool _obscureText = true;
  bool _obscureText2 = true;


  void toggle() {
    _obscureText = !obscureText;
    update();
  }

  void toggle2() {
    _obscureText2 = !obscureText2;
    update();
  }
  bool get obscureText => _obscureText;

  bool get obscureText2 => _obscureText2;

  Icon switchVisibilityIcon() {
    return _obscureText
        ? const Icon(Icons.visibility_off)
        : const Icon(Icons.visibility);
  }
  
  Icon switchVisibilityIcon2() {
    return _obscureText2
        ? const Icon(Icons.visibility_off)
        : const Icon(Icons.visibility);
  }
}
