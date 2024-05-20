import 'package:firebase_core/firebase_core.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:get_storage/get_storage.dart';
import 'package:pdf_signing_app/controllers/authentification_controller.dart';
import 'package:pdf_signing_app/controllers/dark_light_mode_controller.dart';
import 'package:pdf_signing_app/controllers/language_controller.dart';
import 'package:pdf_signing_app/controllers/session_variables_controller.dart';
import 'package:pdf_signing_app/firebase_options.dart';
import 'package:pdf_signing_app/locales/Themes.dart';
import 'package:pdf_signing_app/routes/routes.dart';
import 'locales/locale.dart';

Future<void> main() async {
  await GetStorage.init();
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(options: DefaultFirebaseOptions.currentPlatform);

  runApp(const PdfSigning());
}

class PdfSigning extends StatelessWidget {
  const PdfSigning({super.key});

  @override
  Widget build(BuildContext context) {
    final session = Get.put(SessionVariablesController());
    session.load();
    Get.put(LanguageController());
    Get.put(DarkLightModeController());
    Get.put(AuthentificationController());

    String currentLanguage = Get.find<LanguageController>().chosenLanguage;
    return GetMaterialApp(
      translations: MyLocale(),
      locale: Locale(currentLanguage),
      theme: Themes.lightMode,
      darkTheme: Themes.darkMode,
      themeMode: Get.find<DarkLightModeController>().themMode,
      debugShowCheckedModeBanner: false,
      initialRoute: '/',
      getPages: Routes.routes,
    );
  }
}