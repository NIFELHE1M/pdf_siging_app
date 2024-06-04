import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pdf_signing_app/controllers/delete_controller.dart';

class DeleteScreen extends GetView{
  
  const DeleteScreen({super.key});

  @override
  Widget build(BuildContext context){
    return Scaffold(
      appBar: AppBar(),
      backgroundColor: Theme.of(context).colorScheme.primary,
      body: LayoutBuilder(
        builder: (BuildContext context, BoxConstraints constraints) {
          if (constraints.maxWidth > 600) {
            // Render web version
            return _buildWebdelete(context);
          } else {
            // Render mobile version
            return _buildMobiledelete(context);
          }
        },
      ),
    );
  }

  Widget _buildMobiledelete(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        const SizedBox(
          height: 10,
        ),
        Padding(
          padding: EdgeInsets.only(
              left: MediaQuery.of(context).size.height * 0.02,
              right: MediaQuery.of(context).size.height * 0.02,
              top: 10,
              bottom: 7),
          child: Title(
              color: Theme.of(context).colorScheme.onBackground,
              child: Text(
                "List of employee".tr,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.w800,
                ),
              )),
        ),
        const SizedBox(
          height: 10,
        ),
        Expanded(
        child: StreamBuilder<QuerySnapshot>(
          stream: Get.find<DeleteController>().getAllEmployees(),
          builder: (context, snapshot) {
            if (snapshot.connectionState == ConnectionState.waiting) {
              return const Center(child: CircularProgressIndicator());
            } else if (snapshot.hasError) {
              return Text('Error: ${snapshot.error}');
            } else {
              List<QueryDocumentSnapshot> documents =
                  snapshot.data!.docs.toList();
              return ListView.builder(
                itemCount: documents.length,
                itemBuilder: (context, index) {
                  var data = documents[index].data() as Map<String, dynamic>;
                  String id = documents[index].id;
                  String session = data['session'] as String;
                  String email = data['email'] as String;
                  return Container(
                    padding: const EdgeInsets.all(8.0),
                    margin: const EdgeInsets.symmetric(vertical: 4.0, horizontal: 8.0),
                    decoration: BoxDecoration(
                      color: Theme.of(context).colorScheme.primary,
                      borderRadius: BorderRadius.circular(8.0),
                      boxShadow: [
                        BoxShadow(
                          color: Colors.grey.withOpacity(0.5),
                          spreadRadius: 1,
                          blurRadius: 3,
                          offset: const Offset(0, 2),
                        ),
                      ],
                    ),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Email : $email',
                          style: TextStyle(fontWeight: FontWeight.bold, color: Theme.of(context).colorScheme.onPrimary), 
                        ),
                        const SizedBox(height: 4.0),
                        Text(
                          'Session : $session',
                          style: TextStyle(fontWeight: FontWeight.bold, color: Theme.of(context).colorScheme.onPrimary), 
                        ),
                        const SizedBox(height: 4.0),
                        Row(
                          mainAxisAlignment: MainAxisAlignment.center,
                          children: [
                            ElevatedButton(
                              onPressed: () {
                                showDialog(
                                context: context,
                                builder: (BuildContext ctx) {
                                  return AlertDialog(
                                    title: Text('Please Confirm'.tr),
                                    content: Text('Are you sure to remove the employee?'.tr),
                                    actions: [
                                      // The "Yes" button
                                      TextButton(
                                          onPressed: () {
                                            Navigator.of(context).pop();
                                            // Remove the box
                                            Get.find<DeleteController>().deleteItem(session ,context);
                                            // Close the dialog
                                            Navigator.of(context).pop();
                                          },
                                          child: Text('Yes'.tr)),
                                          TextButton(
                                            onPressed: () {
                                              // Close the dialog
                                              Navigator.of(context).pop();
                                          },
                                          child: Text('No'.tr))
                                    ],
                                  );
                                });

                                //Get.find<DeleteController>().deleteItem(session ,context);
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Theme.of(context).colorScheme.secondary
                              ),
                              child: Text(
                                'Delete'.tr,
                                style: const TextStyle(
                                  color: Color.fromARGB(255, 158, 248, 229) ,
                                ),
                              ),
                            ),
                            const SizedBox(width: 12.0),
                            ElevatedButton(
                              onPressed: () {
                                Get.find<DeleteController>().exportExel(id, context);
                              },
                              style: ElevatedButton.styleFrom(
                                backgroundColor: Theme.of(context).colorScheme.secondary
                              ),
                              child: Text(
                                'Export history'.tr,
                                style: const TextStyle(
                                  color: Color.fromARGB(255, 158, 248, 229) ,
                                ),
                              ),
                            ),
                            const SizedBox(
                              height: 10,
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
                },
              );
            }
          },
        ),
      ),
      ],
    );
  }


  Widget _buildWebdelete(BuildContext context) {
    return Padding(
      padding:const EdgeInsets.all(16.0),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Center(
            child: Text(
              "List of employee".tr,
              style: const  TextStyle(
                fontSize: 24,
                fontWeight: FontWeight.bold,
              ),
            ),
          ),
          const SizedBox(height: 20),
          Expanded(
            child: StreamBuilder<QuerySnapshot>(
              stream: Get.find<DeleteController>().getAllEmployees(),
              builder: (context, snapshot) {
                if (snapshot.connectionState == ConnectionState.waiting) {
                  return const Center(child: CircularProgressIndicator());
                } else if (snapshot.hasError) {
                  return Text('Error: ${snapshot.error}');
                } else {
                  List<QueryDocumentSnapshot> documents =
                      snapshot.data!.docs.toList();
                  return GridView.builder(
                    gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
                      crossAxisCount: 3, // Number of columns in the grid
                      crossAxisSpacing: 10,
                      mainAxisSpacing: 10,
                      childAspectRatio: 3.2, // Aspect ratio of grid items
                    ),
                    itemCount: documents.length,
                    itemBuilder: (context, index) {
                      var data = documents[index].data() as Map<String, dynamic>;
                      String id = documents[index].id;
                      String session = data['session'] as String;
                      String email = data['email'] as String;
                      return Card(
                        elevation: 4,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(8.0),
                        ),
                        child: Center(
                          child: Padding(
                            padding: const EdgeInsets.all(12.0),
                            child: Column(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                Text(
                                  'Email : $email',
                                  style: TextStyle(fontWeight: FontWeight.bold, color: Theme.of(context).colorScheme.onPrimary), 
                                ),
                                const SizedBox(height: 4.0),
                                Text(
                                  'Session : $session',
                                  style: TextStyle(fontWeight: FontWeight.bold, color: Theme.of(context).colorScheme.onPrimary), 
                                ),
                                const SizedBox(height: 15.0),
                                Center(
                                  child: Row(
                                    mainAxisAlignment: MainAxisAlignment.center,
                                    children: [
                                      ElevatedButton(
                                        onPressed: () {
                                          showDialog(
                                context: context,
                                builder: (BuildContext ctx) {
                                  return AlertDialog(
                                    title: Text('Please Confirm'.tr),
                                    content: Text('Are you sure to remove the employee?'.tr),
                                    actions: [
                                      // The "Yes" button
                                      TextButton(
                                          onPressed: () {
                                            Navigator.of(context).pop();
                                            // Remove the box
                                            Get.find<DeleteController>().deleteItem(session ,context);
                                            // Close the dialog
                                            Navigator.of(context).pop();
                                          },
                                          child: Text('Yes'.tr)),
                                          TextButton(
                                            onPressed: () {
                                              // Close the dialog
                                              Navigator.of(context).pop();
                                          },
                                          child: Text('No'.tr))
                                    ],
                                  );
                                });
                                        },
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: Theme.of(context).colorScheme.secondary,
                                        ),
                                        child: Text(
                                          'Delete'.tr,
                                          style: const TextStyle(
                                            color: Color.fromARGB(255, 158, 248, 229),
                                          ),
                                        ),
                                      ),
                                      const SizedBox(width: 12.0),
                                      ElevatedButton(
                                        onPressed: () {
                                          Get.find<DeleteController>().exportExel(id, context);
                                        },
                                        style: ElevatedButton.styleFrom(
                                          backgroundColor: Theme.of(context).colorScheme.secondary
                                        ),
                                        child: Text(
                                          'Export history'.tr,
                                          style: const TextStyle(
                                            color: Color.fromARGB(255, 158, 248, 229),
                                          ),
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      );
                    },
                  );
                }
              },
            ),
          ),
        ],
      ),
    );
  }

}