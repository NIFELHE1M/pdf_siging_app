import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';

class DarkLightModeController extends GetxController {

  final _storage = GetStorage();

  late Icon _themeModeIcon = (_storage.read('Mode') == 'dark')
      ? const Icon(Icons.light_mode_rounded)
      : const Icon(Icons.dark_mode_rounded);

  Mode get mode => (_storage.read('Mode') == 'dark') ? Mode.dark : Mode.light;
  
  ThemeMode get themMode =>(_storage.read('Mode') == 'dark') 
    ? ThemeMode.dark 
    : ThemeMode.light;
  
  Icon get themeModeIcon => _themeModeIcon;

  void modeToggle() {
    switch (mode) {
      case Mode.dark:
        _themeModeIcon = const Icon(Icons.dark_mode_rounded);
        Get.changeThemeMode(ThemeMode.light);
        _storage.write('Mode', 'light');
        break;
      default:
        _themeModeIcon = const Icon(Icons.light_mode_rounded);
        Get.changeThemeMode(ThemeMode.dark);
        _storage.write('Mode', 'dark');
        break;
    }
    update();
  }
}

enum Mode { dark, light }
