// ignore_for_file: use_build_context_synchronously
import 'dart:io';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pdf_signing_app/controllers/mainpagescontroller.dart';
import 'package:pdf_signing_app/controllers/pdfsigningcontroller.dart';
import 'package:pdf_signing_app/controllers/session_variables_controller.dart';
import 'package:pdf_signing_app/models/history.dart';

class SignScreen extends GetView {
  const SignScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {
          if (constraints.maxWidth > 600) {
            // For Web Layout
            return _buildWebLayout(context);
          } else {
            // For Mobile Layout
            return _buildMobileLayout(context);
          }
        },
      ),
    );
  }

  Widget _buildMobileLayout(BuildContext context) {
    // Keep the original mobile layout as it is
     return Scaffold(
      body: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          const SizedBox(
            height: 10,
          ),
          Padding(
            padding: EdgeInsets.only(
                left: MediaQuery.of(context).size.height * 0.02,
                right: MediaQuery.of(context).size.height * 0.02,
                top: 20),
            child: InkWell(
              borderRadius: BorderRadius.circular(15),
              onTap: () async {
                  // Pick the PDF file
                  if (!kIsWeb) {
                    FilePickerResult? result = await FilePicker.platform.pickFiles();
                    if (result != null) {
                      File file = File(result.files.single.path!);
                      // Get the PDF file bytes
                      Uint8List? pdfBytes = await file.readAsBytes();

                      // Call the function to edit the PDF
                        await Get.find<PdfSigningController>().addHistorytoDB(pdfBytes, file.path, context);
                      // Debugging: Print file details
                    }
                  }else{
                    FilePickerResult? result = await FilePicker.platform.pickFiles(
                      type: FileType.custom,
                      allowedExtensions: ['pdf'],
                    );
                    if (result != null) {
                      // Get the PDF file bytes
                      Uint8List pdfBytes = result.files.single.bytes!;
                      // Call the function to edit the PDF
                      await Get.find<PdfSigningController>().addHistorytoDB(pdfBytes, result.names[0] as String, context);
                    }
                  }
              },
              child: Ink(
                height: 130,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  color: Theme.of(context).colorScheme.primary,
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 4,
                      spreadRadius: 2,
                    ),
                  ],
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Text(
                      "sign pdf".tr,
                      style: TextStyle(
                          color: Theme.of(context).colorScheme.secondary,
                          fontWeight: FontWeight.w700,
                          fontSize: 20),
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    Icon(
                      Icons.add_circle_outline_rounded,
                      size: 50,
                      color: Theme.of(context).colorScheme.secondary,
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(
            height: 15,
          ),
          Padding(
            padding: EdgeInsets.only(
              left: MediaQuery.of(context).size.height * 0.02,
              right: MediaQuery.of(context).size.height * 0.02,
              top: 10,
              bottom: 7
            ),
            child: Title(
              color: Theme.of(context).colorScheme.onBackground,
              child:!Get.find<SessionVariablesController>().isAdmin()
                ?Text(
                  "Document signed".tr,
                  style: const TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w800,
                  ),
                )
                :const SizedBox(height: 20,)
            ),
          ),
          GetBuilder<MainPageController>(builder: (controller) {
            return Expanded(
              child: Padding(
                padding: EdgeInsets.only(
                  left: MediaQuery.of(context).size.height * 0.02 - 5,
                  right: MediaQuery.of(context).size.height * 0.02 - 5,
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(20),
                  child: Container(
                    decoration: const BoxDecoration(
                      color: Colors.transparent,
                    ),
                    child:FutureBuilder(
                      future: Get.find<SessionVariablesController>().isEmploye() 
                                ?controller.getallhistory()
                                :controller.getallhistoryAdmin(),
                      builder: (context,snapshot){
                        if (snapshot.connectionState == ConnectionState.waiting) {
                          return Center(child: CircularProgressIndicator(color: Theme.of(context).colorScheme.secondary,)); 
                        } else if (snapshot.hasError) {
                          if(snapshot.data == null){
                            return Center(child: Padding(
                              padding: const EdgeInsets.only(top:30.0),
                              child: Text("you still didn't sing any document".tr),
                            ),);
                          }
                          return Text('Error: ${snapshot.error}');
                        }
                        List<History> history =snapshot.data!;
                        return ListView.builder(
                          itemCount: history.length,
                          itemBuilder: (BuildContext context, int index) {
                            return Padding(
                                  padding: EdgeInsets.only(
                                    top: 10,
                                    left: 5,
                                    right: 5,
                                    bottom: (history.length-1==index)
                                        ? 10
                                        : 0),
                                  child: Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        boxShadow: const [
                          BoxShadow(
                            color: Colors.black12,
                            blurRadius: 4,
                            spreadRadius: 2,
                          ),
                        ],
                        borderRadius: BorderRadius.circular(12),
                        color: Theme.of(context).colorScheme.primary,
                      ),
                      child: Row(
                        mainAxisAlignment: MainAxisAlignment.spaceBetween,
                        children: [
                          Expanded(
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  '${'File name'.tr} : ${history[index].filename}',
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  'date : ${history[index].date.toDate().day}/${history[index].date.toDate().month}/${history[index].date.toDate().year} ${history[index].date.toDate().hour}: ${history[index].date.toDate().minute}',
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            )
                          ),
                          const SizedBox(width: 16),
                          const CircleAvatar(
                            backgroundImage: AssetImage('assets/pdfsigned.png'),
                            radius: 25,
                          ),
                        ],
                      ),
                    )
                                );
                              }
                            );
                          },
                        )
                      )
                    )
                  )
                );
              }
            )
          ]
        )
      );
}

  Widget _buildWebLayout(BuildContext context) {
  return Scaffold(
    body: Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // First Column
        Expanded(
          flex: 1,
          child: Padding(
            padding: const EdgeInsets.symmetric(horizontal: 30, vertical: 20),
            child: InkWell(
              borderRadius: BorderRadius.circular(15),
              onTap: () async {
                // Pick the PDF file
            if (!kIsWeb) {
                    FilePickerResult? result = await FilePicker.platform.pickFiles();
                    if (result != null) {
                      File file = File(result.files.single.path!);
                      // Get the PDF file bytes
                      Uint8List? pdfBytes = file.readAsBytesSync();
                      // Call the function to edit the PDF
                        await Get.find<PdfSigningController>().addHistorytoDB(pdfBytes, result.names[0] as String, context);
                      // Debugging: Print file details
                    }
                  }else{
                    FilePickerResult? result = await FilePicker.platform.pickFiles(
                      type: FileType.custom,
                      allowedExtensions: ['pdf'],
                    );
                    if (result != null) {
                      // Get the PDF file bytes
                      Uint8List pdfBytes = result.files.single.bytes!;
                      // Call the function to edit the PDF
                      await Get.find<PdfSigningController>().addHistorytoDB(pdfBytes, result.names[0] as String, context);
                    }
                  }
              },
              child: Ink(
                // height: 130,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(15),
                  color: Theme.of(context).colorScheme.primary,
                  boxShadow: const [
                    BoxShadow(
                      color: Colors.black12,
                      blurRadius: 4,
                      spreadRadius: 2,
                    ),
                  ],
                ),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Icon(
                      Icons.add_circle_outline_rounded,
                      size: 50,
                      color: Theme.of(context).colorScheme.secondary,
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                    Text(
                      "sign pdf".tr,
                      style: TextStyle(
                        color: Theme.of(context).colorScheme.secondary,
                        fontWeight: FontWeight.w700,
                        fontSize: 20,
                      ),
                    ),
                    const SizedBox(
                      height: 10,
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
        // Second Column
        Expanded(
          flex: 2,
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Padding(
                  padding: const EdgeInsets.only(bottom: 10),
                  child: Title(
                    color: Theme.of(context).colorScheme.onBackground,
                    child: !Get.find<SessionVariablesController>().isAdmin()
                      ?Text(
                        "Document signed".tr,
                        style: const TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w800,
                        ),
                      )
                      :const SizedBox(height: 20,)
                        ),
                  ),
                Expanded(
                  child: GetBuilder<MainPageController>(
                    builder: (controller) {
                      return Container(
                        decoration: const BoxDecoration(
                          color: Colors.transparent,
                        ),
                        child:FutureBuilder(
                                future: Get.find<SessionVariablesController>().isEmploye() 
                                ?controller.getallhistory()
                                :controller.getallhistoryAdmin(),
                                builder: (context, snapshot) {
                                  if (snapshot.connectionState == ConnectionState.waiting) {
                                    return Center(
                                      child: CircularProgressIndicator(color: Theme.of(context).colorScheme.secondary),
                                    );
                                  } else if (snapshot.hasError) {
                                      if(snapshot.data == null){
                                        return Center(child: Padding(
                                          padding: const EdgeInsets.only(top:30.0),
                                          child: Text("you still didn't sing any document".tr),
                                        ),);
                                      }
                                      return Text('Error: ${snapshot.error}');
                                    }
                                  List<History> history= snapshot.data!;
                      
                                  return ListView.builder(
                                    itemCount: history.length,
                                    itemBuilder: (BuildContext context, int index) {
                                      return Padding(
                                            padding: EdgeInsets.only(
                                              top: 10,
                                              left: 5,
                                              right: 5,
                                              bottom: (history.length - 1 == index) ? 10 : 0,
                                            ),
                                            child:  Container(
                                            padding: const EdgeInsets.all(16),
                                            decoration: BoxDecoration(
                      boxShadow: const [
                        BoxShadow(
                          color: Colors.black12,
                          blurRadius: 4,
                          spreadRadius: 2,
                        ),
                      ],
                      borderRadius: BorderRadius.circular(12),
                      color: Theme.of(context).colorScheme.primary,
                                            ),
                                            child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                '${'File name'.tr} : ${history[index].filename}',
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                              const SizedBox(height: 8),
                              Text(
                                'date : ${history[index].date.toDate().day}/${history[index].date.toDate().month}/${history[index].date.toDate().year}   ${history[index].date.toDate().hour}:${history[index].date.toDate().minute}',
                                style: const TextStyle(
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold,
                                ),
                              ),
                            ],
                          )
                        ),
                        const SizedBox(width: 16),
                        const CircleAvatar(
                          backgroundImage: AssetImage('assets/pdfsigned.png'),
                          radius: 25,
                        ),
                      ],
                                            ),
                                          )
                                          );
                                        },
                                      );
                                    },
                                  )
                                );
                              },
                          )    
                        ),
              ]
                      )
                  ),
                ),
              ],
            ),
          );
  }
}