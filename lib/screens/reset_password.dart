// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pdf_signing_app/widgets/Button.dart';
import 'package:pdf_signing_app/widgets/customappbar.dart';
import 'package:pdf_signing_app/widgets/customtextfield.dart';
import '../controllers/authentification_controller.dart';

final _resetFormKey = GlobalKey<FormState>();

class ResetPasswordScreen extends GetView {
  late TextEditingController _email;

  ResetPasswordScreen({super.key}) {
    _email = TextEditingController();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.primary,
      appBar: const CustomAppBar(),
      body: LayoutBuilder(
        builder: (BuildContext context, BoxConstraints constraints) {
          if (constraints.maxWidth > 600) {
            // Web version
            return _buildWebResetPassword(context);
          } else {
            // Mobile version
            return _buildMobileResetPassword(context);
          }
        },
      ),
    );
  }

  Widget _buildWebResetPassword(BuildContext context) {
    return Center(
      child: Container(
        width: MediaQuery.of(context).size.width * 0.4,
        padding: const EdgeInsets.all(20),
        child: _buildResetPasswordForm(context),
      ),
    );
  }

  Widget _buildMobileResetPassword(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: MediaQuery.of(context).size.height * 0.03,
        vertical: MediaQuery.of(context).size.height * 0.02,
      ),
      child: _buildResetPasswordForm(context),
    );
  }

  Widget _buildResetPasswordForm(BuildContext context) {
    return ListView(
      children: [
        Row(
          children: [
            Expanded(
              child: Image(
                image: const AssetImage('assets/email.png'),
                height: MediaQuery.of(context).size.height * 0.38,
              ),
            ),
          ],
        ),
        Form(
          key: _resetFormKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              Center(
                child: Text(
                  "Veuillez saisir votre email".tr,
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.onPrimary,
                    fontSize: 13,
                    fontFamily: AutofillHints.sublocality,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(height: 15),
              CustomTextField.email(
                controller: _email,
              ),
              const SizedBox(height: 15),
              Button(
                onTap: () {
                  if (_resetFormKey.currentState!.validate()) {
                    String emailValue = _email.text;
                    Get.find<AuthentificationController>()
                        .resetPassword(email: emailValue, context: context);
                  }
                },
                text: "Envoyer".tr,
                height: 50,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

