import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pdf_signing_app/controllers/session_variables_controller.dart';
import 'package:pdf_signing_app/widgets/customappbar.dart';

class Home extends GetView{
  
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(),
      body: Text("welcom ${Get.find<SessionVariablesController>().userFirstName}")
      
    );
  }
}