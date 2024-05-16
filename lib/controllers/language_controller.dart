import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class LanguageController extends GetxController {
  final List languages = [
    {'name': 'Francais', 'locale': 'fr'},
    {'name': 'Anglais', 'locale': 'en'},
  ];

  final _storage = GetStorage(); // Instance of GetStorage

  String get chosenLanguage =>
      _storage.read('language') ??
      Get.deviceLocale.toString(); // Retrieve language from GetStorage

  set language(String language) {
    // Store the selected language using GetStorage
    _storage.write('language', language);
    // Update locale
    changeLocale(language);
  }

  void changeLocale(String language) {
    Locale appLocale = Locale(language);
    Get.updateLocale(appLocale);
    update();
  }
}
