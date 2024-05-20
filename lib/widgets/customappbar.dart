import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pdf_signing_app/controllers/authentification_controller.dart';
import 'package:pdf_signing_app/controllers/dark_light_mode_controller.dart';
import 'package:pdf_signing_app/controllers/session_variables_controller.dart';
import 'package:pdf_signing_app/screens/screenwidgets/languagesheet.dart';

class CustomAppBar extends StatelessWidget implements PreferredSizeWidget {

  const CustomAppBar({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        if (constraints.maxWidth < 600) {
          // For mobile layout
          return buildMobileAppBar(context);
        } else {
          // For web layout
          return buildWebAppBar(context);
        }
      },
    );
  }

  AppBar buildMobileAppBar(BuildContext context) {
    return AppBar(
      title: Text("25".tr),  //translation
      toolbarHeight: 55,
      actions: [
        IconButton(
          onPressed: () {
            LanguageBottomSheet.show(context);
          },
          icon: const Icon(Icons.language_sharp),
          iconSize: 30,
        ),
        GetBuilder<DarkLightModeController>(
          builder: (controller) {
            return IconButton(
              onPressed: () {
                controller.modeToggle();
              },
              icon: controller.themeModeIcon,
              iconSize: 30,
            );
          },
        ),
        GetBuilder<AuthentificationController>(
          builder: (authController) {
            if (FirebaseAuth.instance.currentUser != null) {
              return IconButton(
                onPressed: () {
                  authController.signOut(context);
                },
                icon: const Icon(Icons.logout), // Add logout icon for web
                iconSize: 30,
              );
            } else {
              return const SizedBox(); // Hide the icon if not logged in
            }
          }
        ),
      ],
    );
  }

  AppBar buildWebAppBar(BuildContext context) {
    return AppBar(
      title: Text("25".tr),
      toolbarHeight: 55,
      actions: [
        IconButton(
          onPressed: () {
            LanguageBottomSheet.show(context);
          },
          icon: const Icon(Icons.language_sharp),
          iconSize: 30,
        ),
        GetBuilder<DarkLightModeController>(
          builder: (controller) {
            return IconButton(
              onPressed: () {
                controller.modeToggle();
              },
              icon: controller.themeModeIcon,
              iconSize: 30,
            );
          },
        ),
        GetBuilder<AuthentificationController>(
          builder: (authController) {
            if (Get.find<SessionVariablesController>().userId != '') {
              return IconButton(
                onPressed: () {
                  authController.signOut(context);
                },
                icon: const Icon(Icons.logout), // Add logout icon for web
                iconSize: 30,
              );
            } else {
              return const SizedBox(); // Hide the icon if not logged in
            }
          }
        ),
      ],
    );
  }

  @override
  Size get preferredSize => const Size.fromHeight(50);
}
