// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pdf_signing_app/controllers/authentification_controller.dart';
import 'package:pdf_signing_app/widgets/button.dart';
import 'package:pdf_signing_app/widgets/customappbar.dart';
import 'package:pdf_signing_app/widgets/customtextfield.dart';

final _loginFormKey = GlobalKey<FormState>();

class Login extends StatelessWidget {
  late TextEditingController _emailController;
  late TextEditingController _passwordController;

  Login({super.key}) {
    _emailController = TextEditingController();
    _passwordController = TextEditingController();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(),
      backgroundColor: Theme.of(context).colorScheme.primary,
      body: LayoutBuilder(
        builder: (BuildContext context, BoxConstraints constraints) {
          if (constraints.maxWidth > 600) {
            // Render web version
            return _buildWebLogin(context);
          } else {
            // Render mobile version
            return _buildMobileLogin(context);
          }
        },
      ),
    );
  }

  Widget _buildWebLogin(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: MediaQuery.of(context).size.width * 0.1,
        vertical: MediaQuery.of(context).size.height * 0.02,
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Expanded(
            child: Container(
              alignment: Alignment.centerLeft,
              child: Image(
                height: MediaQuery.of(context).size.height * 0.6,
                image: const AssetImage('assets/login_image.png'),
              ),
            ),
          ),
          const SizedBox(width: 35),
          Expanded(
            child: _buildLoginForm(context),
          ),
        ],
      ),
    );
  }

  Widget _buildMobileLogin(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: MediaQuery.of(context).size.width * 0.03,
        vertical: MediaQuery.of(context).size.height * 0.02,
      ),
      child: ListView(
      children: [
        Container(
              alignment: Alignment.centerLeft,
              child: Image(
                height: MediaQuery.of(context).size.height * 0.6,
                image: const AssetImage('assets/login_image.png'),
              ),
            ),
        Form(
          key: _loginFormKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Text(
                  "Veuillez Saisir vos information".tr,
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.onPrimary,
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 15),
              CustomTextField.email(
                controller: _emailController,
              ),
              const SizedBox(height: 15),
              CustomTextField.password(
                controller: _passwordController,
              ),
              const SizedBox(height: 15),
              Row(
                children: [
                  Expanded(child: Container()),
                  GestureDetector(
                    onTap: () {
                      Get.toNamed('/resetPasswordScreen');
                    },
                    child: Text(
                       "Mot de passe oublie?".tr,
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.secondary,
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 25),
              Button(
                onTap: () {
                  if (_loginFormKey.currentState!.validate()) {
                    Get.find<AuthentificationController>().login(
                      context: context,
                      email: _emailController.text,
                      password: _passwordController.text,
                    );
                  }
                },
                text: "Se connecter".tr,
                height: 50,
              ),
              const SizedBox(height: 15),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Vous n'avez pas de compte ?".tr,
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.onPrimary,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      Get.toNamed('/signUp');
                    },
                    child: Text(
                      "Creer Compte".tr,

                      style: TextStyle(
                        color: Theme.of(context).colorScheme.secondary,
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 15),
            ],
          ),
        ),
      ],
    )
    );
  }




  Widget _buildLoginForm(BuildContext context) {
    double sizedBoxHeight = MediaQuery.of(context).size.width > 600 ? 0.35 : 0.05;

    return ListView(
      children: [
       SizedBox(height: MediaQuery.of(context).size.height * sizedBoxHeight),
        Form(
          key: _loginFormKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Text(
                  "Veuillez Saisir vos information".tr,
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.onPrimary,
                    fontSize: 13,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 15),
              CustomTextField.email(
                controller: _emailController,
              ),
              const SizedBox(height: 15),
              CustomTextField.password(
                controller: _passwordController,
              ),
              const SizedBox(height: 15),
              Row(
                children: [
                  Expanded(child: Container()),
                  GestureDetector(
                    onTap: () {
                      Get.toNamed('/resetPasswordScreen');
                    },
                    child: Text(
                       "Mot de passe oublie?".tr,
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.secondary,
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 25),
              Button(
                onTap: () {
                  if (_loginFormKey.currentState!.validate()) {
                    Get.find<AuthentificationController>().login(
                      context: context,
                      email: _emailController.text,
                      password: _passwordController.text,
                    );
                  }
                },
                text: "Se connecter".tr,
                height: 50,
              ),
              const SizedBox(height: 15),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    "Vous n'avez pas de compte ?".tr,
                    style: TextStyle(
                      color: Theme.of(context).colorScheme.onPrimary,
                      fontSize: 12,
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  GestureDetector(
                    onTap: () {
                      Get.toNamed('/signUp');
                    },
                    child: Text(
                      "Creer Compte".tr,

                      style: TextStyle(
                        color: Theme.of(context).colorScheme.secondary,
                        fontSize: 13,
                        fontWeight: FontWeight.bold,
                      ),
                    ),
                  ),
                ],
              ),
              const SizedBox(height: 15),
            ],
          ),
        ),
      ],
    );
  }
}
