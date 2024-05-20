// ignore_for_file: must_be_immutable

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pdf_signing_app/controllers/authentification_controller.dart';
import 'package:pdf_signing_app/widgets/button.dart';
import 'package:pdf_signing_app/widgets/customappbar.dart';
import 'package:pdf_signing_app/widgets/customtextfield.dart';


final _signUpFormKey = GlobalKey<FormState>();

class SignUp extends GetView {
  late TextEditingController _firstName;
  late TextEditingController _lastName;
  late TextEditingController _id;
  late TextEditingController _email;
  late TextEditingController _phoneNumber;
  late TextEditingController _password;
  late TextEditingController _confirmationPassword;
  late TextEditingController _session;

  SignUp({super.key}) {
    _firstName = TextEditingController();
    _lastName = TextEditingController();
    _id = TextEditingController();
    _email = TextEditingController();
    _phoneNumber = TextEditingController();
    _password = TextEditingController();
    _confirmationPassword = TextEditingController();
    _session = TextEditingController();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(),
      backgroundColor: Theme.of(context).colorScheme.primary,
      body: Padding(
        padding: EdgeInsets.symmetric(
            horizontal: MediaQuery.of(context).size.height * 0.03,
            vertical: MediaQuery.of(context).size.height * 0.02),
        child: LayoutBuilder(
          builder: (BuildContext context, BoxConstraints constraints) {
            if (constraints.maxWidth > 600) {
              // Web version
              return _buildWebSignup(context);
            } else {
              // Mobile version
              return _buildMobileSignup(context);
            }
          },
        ),
      ),
    );
  }

  Widget _buildWebSignup(BuildContext context) {
    return Center(
      child: Container(
        width: MediaQuery.of(context).size.width * 0.6,
        padding: const EdgeInsets.all(20),
        child: _buildSignupForm(context),
      ),
    );
  }

  Widget _buildMobileSignup(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: MediaQuery.of(context).size.height * 0.03,
        vertical: MediaQuery.of(context).size.height * 0.02,
      ),
      child: _buildSignupForm(context),
    );
  }

  Widget _buildSignupForm(BuildContext context) {
    return ListView(
      children: [
        const SizedBox(height: 20),
        Column(
          children: [
            Hero(
              tag: 'logo',
              child: Row(children: [
                Expanded(
                  child: Image(
                    height: MediaQuery.of(context).size.height * 0.2,
                    image: const AssetImage('assets/login_image.png'),
                  ),
                ),
              ]),
            ),
          ],
        ),
        SizedBox(height: MediaQuery.of(context).size.height * 0.02),
        Form(
          key: _signUpFormKey,
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Center(
                child: Text(
                  "Veuillez Saisir vous information".tr,
                  style: TextStyle(
                    color: Theme.of(context).colorScheme.onPrimary,
                    fontSize: 13,
                    fontFamily: AutofillHints.sublocality,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
              const SizedBox(
                height: 15,
              ),
              Row(
                children: [
                  Expanded(
                    //prnom-----------------------/
                    child: CustomTextField.prenom(
                      controller: _firstName,
                    ),
                  ),
                  const SizedBox(
                    width: 10,
                  ),
                  Expanded(
                    //nom----------------------
                    child: CustomTextField.nom(
                      controller: _lastName,
                    ),
                  ),
                ],
              ),
              //email--------------------/
              const SizedBox(
                height: 15,
              ),
              CustomTextField.cin(
                controller: _id,
              ),
              //email--------------------/
              const SizedBox(
                height: 15,
              ),
              CustomTextField.session(
                controller: _session
              ),
              const SizedBox(
                height: 15,
              ),
              CustomTextField.email(
                controller: _email,
              ),
              //numero-------------------/
              const SizedBox(
                height: 15,
              ),
              CustomTextField.phone(
                controller: _phoneNumber,
              ),
              //mot de passe ------------/
              const SizedBox(
                height: 15,
              ),
              CustomTextField.password(
                controller: _password,
              ),
              //mot de passe ------------/
              const SizedBox(
                height: 15,
              ),
              CustomTextField.comfirmPassword(
                controller: _confirmationPassword,
              ),
              const SizedBox(
                height: 25,
              ),
              Button(
                onTap: () {
                  if (_signUpFormKey.currentState!.validate()) {
                    String firstNameValue = _firstName.text;
                    String lastNameValue = _lastName.text;
                    String idValue = _id.text;
                    String emailValue = _email.text;
                    String phoneNumberValue = _phoneNumber.text;
                    String passwordValue = _password.text;
                    String confirmationPasswordValue = _confirmationPassword.text;
                    String session = _session.text;

                    Get.find<AuthentificationController>().signUp(
                        context: context,
                        firstName: firstNameValue,
                        lastName: lastNameValue,
                        id: idValue,
                        email: emailValue,
                        password: passwordValue,
                        phoneNumber: phoneNumberValue,
                        confirmationPassword: confirmationPasswordValue,
                        session: session
                      );
                  }
                },
                text: "S'identifier".tr,
                height: 50,
              ),
            ],
          ),
        ),
      ],
    );
  }
}

