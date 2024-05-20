import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:pdf_signing_app/controllers/add_staff_controller.dart';
import 'package:pdf_signing_app/widgets/customtextfield.dart';

final _addStaffFormKey = GlobalKey<FormState>();

// ignore: must_be_immutable
class AddStaffScreen extends GetView {
  late TextEditingController _session;


   AddStaffScreen({super.key}){
    _session = TextEditingController();
   }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      backgroundColor: Theme.of(context).colorScheme.primary,
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          if (_addStaffFormKey .currentState!.validate()) {
            Get.find<AddStaffController>().addemployee(context: context, session: _session.text);
          }
        },
        backgroundColor: Theme.of(context).colorScheme.secondary,
        child: const Icon(
          Icons.save,
          color:Color.fromARGB(255, 158, 248, 229),
        ),
      ),
      body: LayoutBuilder(
        builder: (BuildContext context, BoxConstraints constraints) {
          if (constraints.maxWidth > 600) {
            // Render web version
            return _buildWebAddStaff(context);
          } else {
            // Render mobile version
            return _buildMobileaddStaff(context);
          }
        },
      ),
    );
  }

  Widget _buildMobileaddStaff(BuildContext context) {
    return Form(
      key: _addStaffFormKey,
      child: Padding(
        padding: const EdgeInsets.all(20),
        child: ListView(
          children: [
            Title(
              color: Theme.of(context).colorScheme.onBackground,
              child: Text(
                "Add employee".tr, //translation
                style: const TextStyle(
                  fontSize: 22,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            const SizedBox(height: 20),
            CustomTextField.session(
              controller: _session,
            ),
            const SizedBox(height: 20),
            /***************************/
          ],
        ),
      ),
    );
  }

   Widget _buildWebAddStaff(BuildContext context) {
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
                image:  const AssetImage('assets/addstaff.png'),
              ),
            ),
          ),
          const SizedBox(width: 35),
          Expanded(
            child: SingleChildScrollView(
              child: ConstrainedBox(
                constraints: const BoxConstraints(maxWidth: 600), // Limit width for web
                child: Form(
                  key: _addStaffFormKey,
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                      Center(
                        child: Title(
                            color: Theme.of(context).colorScheme.onBackground,
                            child: Text(
                              "Add employee".tr, //translation
                              style: const TextStyle(
                                fontSize: 22,
                                fontWeight: FontWeight.w700,
                              ),
                            ),
                          ), 
                        ),
                        const SizedBox(height: 20),
                        SizedBox(
                          width: MediaQuery.of(context).size.width * 0.8,
                          child: CustomTextField.session(
                            controller: _session,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
