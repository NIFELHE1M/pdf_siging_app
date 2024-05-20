import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pdf_signing_app/controllers/buttomnavcontroller.dart';
import 'package:pdf_signing_app/controllers/session_variables_controller.dart';
import 'package:pdf_signing_app/screens/home.dart';
import 'package:pdf_signing_app/screens/signdocandhistoryscreen.dart';
import 'package:pdf_signing_app/widgets/buttomnav.dart';
import 'package:pdf_signing_app/widgets/customappbar.dart';

class MainScreen extends GetView {
  const MainScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: LayoutBuilder(
        builder: (BuildContext context, BoxConstraints constraints) {
          if (constraints.maxWidth > 600) {
            // Render web version
            return _buildWebView(context);
          } else {
            // Render mobile version
            return _buildMobileView(context);
          }
        },
      ),
    );
  }

  Widget _buildMobileView(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(),
      bottomNavigationBar: !Get.find<SessionVariablesController>().isAdmin()?const ButtomNavBar():null,
      body: SizedBox(
        width: MediaQuery.of(context).size.width,
        height: MediaQuery.of(context).size.height,
        child: PageView(
          pageSnapping: true,
          allowImplicitScrolling: false,
          controller: Get.find<BottomNavBarController>().pageController,
          onPageChanged: Get.find<BottomNavBarController>().onPageChanged,
          children: const [
            Home(),
            SignScreen(),
          ],
        ),
      ),
    );
  }

  Widget _buildWebView(BuildContext context) {
    bool isAdmin = Get.find<SessionVariablesController>().isAdmin();
    return Scaffold(
      appBar: const CustomAppBar(),
      body: Row(
        children: [
          Expanded(
         flex: isAdmin ? 0 : 1, // Assign flex only if user is not an admin
          child: isAdmin
              ? const SizedBox.shrink() // Use a zero-sized container if user is admin
              : const NavigationRailWidget(),
          ),
          Expanded(
            flex: isAdmin ? 5 : 5, // Assign flex to give page view desired space
            child: PageView(
              controller: Get.find<BottomNavBarController>().pageController,
              onPageChanged: Get.find<BottomNavBarController>().onPageChanged,
              children: const [
                Home(),
                SignScreen(),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
