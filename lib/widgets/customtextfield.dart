import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pdf_signing_app/controllers/custom_text_field_contoller.dart';
import 'package:pdf_signing_app/utils/Input_validation.dart';

// ignore: must_be_immutable
class CustomTextField extends StatelessWidget {
  final InputValidation inputValidation = InputValidation();
  final TextEditingController controller;
  final CustomFieldType? type;
  final bool? iseditable;

  CustomTextField.nom({
    super.key,
    required this.controller,
    this.type = CustomFieldType.lastName,
    this.iseditable
  });

  CustomTextField.prenom({
    super.key,
    required this.controller,
    this.type = CustomFieldType.firstName,
    this.iseditable
  });

  CustomTextField.cin({
    super.key,
    required this.controller,
    this.type = CustomFieldType.cin,
    this.iseditable
  });

  CustomTextField.email({
    super.key,
    required this.controller,
    this.type = CustomFieldType.email,
    this.iseditable
  });

  CustomTextField.number({
    super.key,
    required this.controller,
    this.type = CustomFieldType.number,
    this.iseditable
  });

  CustomTextField.password({
    super.key,
    required this.controller,
    this.type = CustomFieldType.password,
    this.iseditable
  });

  CustomTextField.comfirmPassword({
    super.key,
    required this.controller,
    this.type = CustomFieldType.cofirmPassword,
    this.iseditable
  });

  CustomTextField.phone({
    super.key,
    required this.controller,
    this.type = CustomFieldType.phone,
    this.iseditable
  });

  CustomTextField.session({
    super.key,
    required this.controller,
    this.type = CustomFieldType.session,
    this.iseditable
  });

  @override
  Widget build(BuildContext context) {
    switch (type) {
      case CustomFieldType.firstName:
        return TextFormField(
          validator: (value) {
            if (value == null || value.isEmpty) {
              return "Ce champ est vide".tr;
            }
            return InputValidation.isValidFirstName(value);
          },
          readOnly: iseditable??false,
          controller: controller,
          keyboardType: TextInputType.text,
          obscureText: false,
          style: TextStyle(
            color: Theme.of(context).colorScheme.onPrimary,
          ),
          decoration: InputDecoration(
            labelText: "Prenom".tr,
            prefixIcon: const Icon(Icons.account_box_sharp),
          ),
        );
      case CustomFieldType.session:
        return TextFormField(
          validator: (value) {
            if (value == null || value.isEmpty) {
              return "Ce champ est vide".tr;
            }
            return InputValidation.isSessionValide(value);
          },
          readOnly: iseditable??false,
          controller: controller,
          keyboardType: TextInputType.text,
          obscureText: false,
          style: TextStyle(
            color: Theme.of(context).colorScheme.onPrimary,
          ),
          decoration: InputDecoration(
            labelText: "Session".tr,
            prefixIcon: const Icon(Icons.account_box_sharp),
          ),
        );
      case CustomFieldType.lastName:
        return TextFormField(
          validator: (value) {
            if (value == null || value.isEmpty) {
              return "Ce champ est vide".tr;
            }
            return InputValidation.isValidLastName(value);
          },
          readOnly: iseditable??false,
          controller: controller,
          keyboardType: TextInputType.text,
          obscureText: false,
          style: TextStyle(
            color: Theme.of(context).colorScheme.onPrimary,
          ),
          decoration: InputDecoration(
            labelText: "Nom".tr,
            prefixIcon: const Icon(Icons.account_box_sharp),
          ),
        );
      case CustomFieldType.cin:
        return TextFormField(
          validator: (value) {
            if (value == null || value.isEmpty) {
              return "Ce champ est vide".tr;
            }
            return InputValidation.isValidCin(value);
          },
          readOnly: iseditable??false,
          controller: controller,
          keyboardType: TextInputType.multiline,
          obscureText: false,
          style: TextStyle(
            color: Theme.of(context).colorScheme.onPrimary,
          ),
          decoration: InputDecoration(
            labelText: "entrez votre cin".tr,
            prefixIcon: const Icon(Icons.perm_identity_outlined),
          ),
        );
      //------------------------------
      case CustomFieldType.number:
        return TextFormField(
          validator: (value) {
            if (value == null || value.isEmpty) {
              return "Ce champ est vide".tr;
            }
            return null;
          },
          readOnly: iseditable??false,
          controller: controller,
          keyboardType: TextInputType.number,
          obscureText: false,
          style: TextStyle(
            color: Theme.of(context).colorScheme.onPrimary,
          ),
          decoration: InputDecoration(
            filled: false,
            labelText: "entrez votre numéro".tr,
            prefixIcon: const Icon(Icons.numbers),
          ),
        );
      //------------------------------
      case CustomFieldType.email:
        return TextFormField(
          validator: (value) {
            if (value == null || value.isEmpty) {
              return "Ce champ est vide".tr;
            }
            return InputValidation.isValidEmail(value);
          },
          readOnly: iseditable??false,
          style: TextStyle(
            color: Theme.of(context).colorScheme.onPrimary,
          ),
          controller: controller,
          keyboardType: TextInputType.emailAddress,
          obscureText: false,
          decoration: InputDecoration(
            labelText: "Email".tr,
            prefixIcon: const Icon(Icons.email_sharp),
          ),
        );

      //------------------------------
      case CustomFieldType.password:
        return GetBuilder<CustomTextFieldController>(
          builder: (customtextfieldcontroller) {
            return TextFormField(
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "Ce champ est vide".tr;
                }
                return InputValidation.isValidPassword(value);
              },
              readOnly: iseditable??false,
              controller: controller,
              keyboardType: TextInputType.multiline,
              obscureText: customtextfieldcontroller.obscureText,
              style: TextStyle(
                color: Theme.of(context).colorScheme.onPrimary,
              ),
              decoration: InputDecoration(
                labelText: "Mote de passe".tr,
                prefixIcon: const Icon(Icons.lock_sharp),
                suffixIcon: IconButton(
                  onPressed: customtextfieldcontroller.toggle,
                  icon: customtextfieldcontroller.switchVisibilityIcon(),
                ),
              ),
            );
          },
        );
      //------------------------------
      case CustomFieldType.text:
        return TextFormField(
          readOnly: iseditable??false,
          controller: controller,
          keyboardType: TextInputType.number,
          obscureText: false,
          style: TextStyle(
            color: Theme.of(context).colorScheme.onPrimary,
          ),
          decoration: const InputDecoration(
            filled: false,
          ),
        );

      //------------------------------
      case CustomFieldType.phone:
        return TextFormField(
          validator: (value) {
            if (value == null || value.isEmpty) {
              return "Ce champ est vide".tr;
            }
            return InputValidation.isValidPhoneNumber(value);
          },
          readOnly: iseditable??false,
          controller: controller,
          keyboardType: TextInputType.number,
          obscureText: false,
          style: TextStyle(
            color: Theme.of(context).colorScheme.onPrimary,
          ),
          decoration: InputDecoration(
            filled: false,
            labelText: "Numero".tr,
            prefixIcon: const Icon(Icons.phone),
          ),
        );
      default:
        return GetBuilder<CustomTextFieldController>(
          builder: (customtextfieldcontroller2) {
            return TextFormField(
              validator: (value) {
                if (value == null || value.isEmpty) {
                  return "Ce champ est vide".tr;
                }
                return InputValidation.isValidPassword(value);
              },
              readOnly: iseditable??false,
              controller: controller,
              keyboardType: TextInputType.multiline,
              obscureText: customtextfieldcontroller2.obscureText2,
              style: TextStyle(
                color: Theme.of(context).colorScheme.onPrimary,
              ),
              decoration: InputDecoration(
                filled: false,
                labelText: "Mote de passe".tr,
                prefixIcon: const Icon(Icons.lock_sharp),
                suffixIcon: IconButton(
                  onPressed: customtextfieldcontroller2.toggle2,
                  icon: customtextfieldcontroller2.switchVisibilityIcon2(),
                ),
              ),
            );
          },
        );
    }
  }
}

enum CustomFieldType {
  email,
  phone,
  password,
  cofirmPassword,
  text,
  cin,
  firstName,
  lastName,
  number,
  session
}
