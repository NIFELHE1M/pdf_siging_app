// ignore_for_file: use_build_context_synchronously
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pdf_signing_app/controllers/mainpagescontroller.dart';
import 'package:pdf_signing_app/controllers/session_variables_controller.dart';
import 'package:pdf_signing_app/models/history.dart';
import 'package:pdf_signing_app/widgets/calendar.dart';
import 'package:pdf_signing_app/widgets/statistique.dart';

class Home extends GetView{
  
  const Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: LayoutBuilder(
        builder: (context, constraints) {
          if (constraints.maxWidth < 600) {
            // For mobile layout
            return buildMobileView(context);
          } else {
            // For web layout
            return buildWebView(context);
          }
        },
      ),

    );
  }

  Widget buildMobileView(BuildContext context) {
    return ListView(
      children: [
        SizedBox(height: MediaQuery.of(context).size.height * .015),
        Padding(
          padding: EdgeInsets.symmetric(
            horizontal: MediaQuery.of(context).size.height * 0.02,
          ),
          child: CalendarHome(),
        ),
        SizedBox(height: MediaQuery.of(context).size.height * .04),
        Padding(
          padding: EdgeInsets.symmetric(
            horizontal: MediaQuery.of(context).size.height * .04
          ),
          child: (!Get.find<SessionVariablesController>().isAdmin())
            ?Text(
              'Last document signed'.tr,
              style: const TextStyle(
                fontSize: 15, fontWeight: FontWeight.w800,
              ),
            )
            :null,
        ),
        if(!Get.find<SessionVariablesController>().isAdmin()) const SizedBox(
          height: 10,
        ),
        if(!Get.find<SessionVariablesController>().isAdmin()) Padding(
          padding: EdgeInsets.symmetric(
            horizontal: MediaQuery.of(context).size.height * 0.02,
          ),
          child: GetBuilder<MainPageController>(
            builder: (controller){
              return FutureBuilder<Historys>(
                future: controller.getLatestdocSigned(), 
                builder: (context, snapshot){
                  if (snapshot.connectionState == ConnectionState.waiting) {
                    return const Center(child: CircularProgressIndicator());
                  } else if (snapshot.hasError) {
                    return Center(child: Text('Error: ${snapshot.error}'));
                  } else if (!snapshot.hasData) {
                    return const Center(child: Text('No history found.'));
                  }else{
                    final history = snapshot.data;
                    return history == null
                    ?Container(
                      height: 150,
                      padding: const EdgeInsets.all(8),
                      decoration: BoxDecoration(
                        color: Theme.of(context).colorScheme.primary,
                        borderRadius: BorderRadius.circular(15),
                        boxShadow: const [
                          BoxShadow(
                            color: Colors.black12,
                            blurRadius: 4,
                            spreadRadius: 2,
                          ),
                        ],
                      ),
                      child: Center(child: Text('no pdf are signed yet'.tr))
                    )
                    :Container(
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
                                  '${'File name'.tr} : ${history.filename}',
                                  style: const TextStyle(
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                                const SizedBox(height: 8),
                                Text(
                                  'date : ${history.date.toDate().day}/${history.date.toDate().month}/${history.date.toDate().year} ${history.date.toDate().hour}: ${history.date.toDate().minute}',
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
                    );
                  }
                }
              );
            },
          ),
        ),
        if(!Get.find<SessionVariablesController>().isAdmin()) const SizedBox(
          height: 15,
        ),
        if(!Get.find<SessionVariablesController>().isAdmin()) 
        Padding(
          padding: EdgeInsets.symmetric(
            horizontal: MediaQuery.of(context).size.height * .04
          ),
          child: Text(
            '${'the chart of '.tr}${DateTime.now().year}',
            style: const TextStyle(
              fontSize: 15, fontWeight: FontWeight.w800,
            ),
          )
        ),
        if(!Get.find<SessionVariablesController>().isAdmin()) const SizedBox(
          height: 15,
        ),
        if(!Get.find<SessionVariablesController>().isAdmin()) Padding(
          padding: EdgeInsets.symmetric(
            horizontal: MediaQuery.of(context).size.height * 0.02,
          ),
          child: const DocumentSigningLineChart(),
        ),

        if(!Get.find<SessionVariablesController>().isAdmin())const SizedBox(
            height: 10,
          ),
        if(Get.find<SessionVariablesController>().isAdmin())
        Padding(
          padding: EdgeInsets.only(
              left: MediaQuery.of(context).size.height * 0.02,
              right: MediaQuery.of(context).size.height * 0.02,
              ),
          child: InkWell(
            borderRadius: BorderRadius.circular(15),
            onTap: () async {
          
              Get.toNamed('/addStaffScreen');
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
                    "Add employee".tr,  //translation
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
        if(Get.find<SessionVariablesController>().isAdmin())const SizedBox(
          height: 10,
        ),
        if(Get.find<SessionVariablesController>().isAdmin())
        Padding(
          padding: EdgeInsets.only(
              left: MediaQuery.of(context).size.height * 0.02,
              right: MediaQuery.of(context).size.height * 0.02,
              ),
          child: InkWell(
            borderRadius: BorderRadius.circular(15),
            onTap: () async {
              Get.toNamed('/deleteScreen');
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
                    "List employe".tr,  //translation
                    style: TextStyle(
                        color: Theme.of(context).colorScheme.secondary,
                        fontWeight: FontWeight.w700,
                        fontSize: 20),
                  ),
                  const SizedBox(
                    height: 10,
                  ),
                  Icon(
                    Icons.list_rounded,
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
        if(Get.find<SessionVariablesController>().isAdmin()) const SizedBox(
          height: 15,
        ),
        if(Get.find<SessionVariablesController>().isAdmin()) 
        Padding(
          padding: EdgeInsets.symmetric(
            horizontal: MediaQuery.of(context).size.height * .04
          ),
          child: Text(
            '${'Admin chart of '.tr}${DateTime.now().year}',
            style: const TextStyle(
              fontSize: 15, fontWeight: FontWeight.w800,
            ),
          )
        ),
        if(Get.find<SessionVariablesController>().isAdmin()) const SizedBox(
          height: 15,
        ),
        if(Get.find<SessionVariablesController>().isAdmin()) Padding(
          padding: EdgeInsets.symmetric(
            horizontal: MediaQuery.of(context).size.height * 0.02,
          ),
          child: const DocumentSigningLineChart(),
        ),
      ],
    );
  }

  Widget buildWebView(BuildContext context) {
    return SingleChildScrollView(
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Calendar Column
          Expanded(
            flex: 2,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [ // Adjusted size of the calendar
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 10),
                      child: CalendarHome(),
                    ),
                    const SizedBox(height: 10),
                    if(Get.find<SessionVariablesController>().isEmploye()) Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 2),
                      child: Text(
                        'Last document signed'.tr,
                        style: const TextStyle(
                          fontSize: 15, fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    if(Get.find<SessionVariablesController>().isEmploye()) const SizedBox(
                      height: 10,
                    ),
                    if(Get.find<SessionVariablesController>().isEmploye()) Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 20,vertical: 10),
                      child: GetBuilder<MainPageController>(
                        builder: (controller){
                          return FutureBuilder<Historys>(
                            future: controller.getLatestdocSigned(), 
                            builder: (context, snapshot){
                              if (snapshot.connectionState == ConnectionState.waiting) {
                                return const Center(child: CircularProgressIndicator());
                              } else if (snapshot.hasError) {
                                return Center(child: Text('Error: ${snapshot.error}'));
                              }else{
                                final history = snapshot.data;
                                return history == null
                                ?Container(
                                  height: 150,
                                  padding: const EdgeInsets.all(8),
                                  decoration: BoxDecoration(
                                    color: Theme.of(context).colorScheme.primary,
                                    borderRadius: BorderRadius.circular(15),
                                    boxShadow: const [
                                      BoxShadow(
                                        color: Colors.black12,
                                        blurRadius: 4,
                                        spreadRadius: 2,
                                      ),
                                    ],
                                  ),
                                  child: Center(child: Text('no pdf are signed yet'.tr))
                                )
                                :Container(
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
                                              '${'File name'.tr} : ${history.filename}',
                                              style: const TextStyle(
                                                fontSize: 16,
                                                fontWeight: FontWeight.bold,
                                              ),
                                            ),
                                            const SizedBox(height: 8),
                                            Text(
                                              'date : ${history.date.toDate().day}/${history.date.toDate().month}/${history.date.toDate().year} ${history.date.toDate().hour}: ${history.date.toDate().minute}',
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
                                );
                              }
                            }
                          );
                        },
                      ),
                    ),
                    if(Get.find<SessionVariablesController>().isEmploye()) const SizedBox(
                      height: 15,
                    ),
                    if(Get.find<SessionVariablesController>().isAdmin()) const SizedBox(
          height: 15,
        ),
        if(Get.find<SessionVariablesController>().isAdmin()) 
        Padding(
          padding: EdgeInsets.symmetric(
            horizontal: MediaQuery.of(context).size.height * .04
          ),
          child: Text(
            '${'Admin chart of '.tr}${DateTime.now().year}',
            style: const TextStyle(
              fontSize: 15, fontWeight: FontWeight.w800,
            ),
          )
        ),
        if(Get.find<SessionVariablesController>().isAdmin()) const SizedBox(
          height: 15,
        ),
        if(Get.find<SessionVariablesController>().isAdmin()) Padding(
          padding: EdgeInsets.symmetric(
            horizontal: MediaQuery.of(context).size.height * 0.02,
          ),
          child: const DocumentSigningLineChart(),
        ),
                  ],
                  
            ),
          ),
          if(Get.find<SessionVariablesController>().isEmploye())
          Expanded(
            flex: 2,
            child: Padding(
              padding: const  EdgeInsets.symmetric(horizontal: 35,vertical: 10),
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(
                      '${'the chart of '.tr}${DateTime.now().year}',
                      style: const TextStyle(
                        fontSize: 15, fontWeight: FontWeight.w800,
                      ),
                    ),
                    const SizedBox(
                      height: 15,
                    ),
                    const DocumentSigningLineChart(),
                    const SizedBox(
                      height: 10,
                    )
                  ]
                )
              )
            )
          ),
          if(Get.find<SessionVariablesController>().isAdmin()) 
          Expanded(
            flex: 2,
            child: Padding(
              padding: const  EdgeInsets.symmetric(horizontal: 35,vertical: 10),
              child: Padding(
                padding: const EdgeInsets.all(20.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    ElevatedButton(
                      onPressed: () async {
                        Get.toNamed('/addStaffScreen');
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Theme.of(context).colorScheme.primary,
                        elevation: 4,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "Add employee".tr,
                            style: TextStyle(
                              color: Theme.of(context).colorScheme.secondary,
                              fontWeight: FontWeight.w700,
                              fontSize: 20,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Icon(
                            Icons.add_circle_outline_rounded,
                            size: 50,
                            color: Theme.of(context).colorScheme.secondary,
                          ),
                        ],
                      ),
                    ),
                    const SizedBox(height: 10),
                    ElevatedButton(
                      onPressed: () async {
                        Get.toNamed('/deleteScreen');
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Theme.of(context).colorScheme.primary,
                        elevation: 4,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(15),
                        ),
                      ),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          Text(
                            "List employe".tr,
                            style: TextStyle(
                              color: Theme.of(context).colorScheme.secondary,
                              fontWeight: FontWeight.w700,
                              fontSize: 20,
                            ),
                          ),
                          const SizedBox(height: 10),
                          Icon(
                            Icons.delete_outline_rounded,
                            size: 50,
                            color: Theme.of(context).colorScheme.secondary,
                          ),
                        ],
                      ),
                    ),
                  ]
                )
              )
            )  
          ),
        ]
      )  
    );
  }
}