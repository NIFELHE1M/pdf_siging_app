import 'package:get/get.dart';
import 'package:pdf_signing_app/bindings/auhtentification_screens_bindings.dart';
import 'package:pdf_signing_app/screens/home.dart';
import 'package:pdf_signing_app/screens/login.dart';
import 'package:pdf_signing_app/screens/reset_password.dart';
import 'package:pdf_signing_app/screens/singup.dart';

class Routes {
  static final routes = [
    GetPage(
      name: "/home",
      page: () => const Home(),
      //binding: MainScreenBindings(),
      transition: Transition.rightToLeft,
      transitionDuration: const Duration(milliseconds: 500),
    ),
     /* GetPage(
      name: '/addStaffScreen',
      page: () =>  AddStaffScreen(),
      binding: AddStaffBinding(),
      transition: Transition.downToUp,
      transitionDuration: const Duration(milliseconds: 450),
    ), */
    /* GetPage(
      name: '/deleteScreen',
      page: () => DeleteScreen(),
      binding: DeleteBinding(),
      transition: Transition.downToUp,
      transitionDuration: const Duration(milliseconds: 450),
    ), */
    GetPage(
      name: "/",
      page: () => Login(),
      binding: AuthentificationBindings(),
      transition: Transition.leftToRight,
      children: [
        GetPage(
          name: "/signUp",
          page: () => SignUp(),
          transition: Transition.fadeIn
        ),
          GetPage(
            name: "/resetPasswordScreen",
            page: () => ResetPasswordScreen(),
            transition: Transition.fadeIn)
      ]
    ),
  ];
}
