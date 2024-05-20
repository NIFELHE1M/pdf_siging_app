import 'package:flutter/material.dart';

import 'package:get/get.dart';
import 'package:pdf_signing_app/screens/home.dart';
import 'package:pdf_signing_app/screens/signdocandhistoryscreen.dart';

class BottomNavBarController extends GetxController {
  final List<IconData> icons = [
    Icons.home_filled,
    Icons.edit_document,
  ];

  late List<String> labels = [
    'Home',
    'Sign pdf',
  ];

  late PageController pageController;

  var selectedIndex = 0;

  // List of pages corresponding to the navigation items
  final List<Widget> pages = const [
    Home(),
    SignScreen(),
  ];

  @override
  void onInit() {
    super.onInit();
    pageController = PageController(initialPage: selectedIndex);
  }

  @override
  void onClose() {
    pageController.dispose();
    super.onClose();
  }

  void updateIndex(int index) {
    if (selectedIndex != index) {
      selectedIndex = index;
      // Trigger UI rebuild
      update();
    }
  }

  void navigateToPage(int index) {
    pageController.animateToPage(
      index,
      duration: const Duration(milliseconds: 200),
      curve: Curves.ease,
    );
  }

  // Define onPageChanged method
  void onPageChanged(int index) {
    updateIndex(index);
  }
}
