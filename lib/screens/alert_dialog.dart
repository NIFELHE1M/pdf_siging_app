import 'package:flutter/material.dart';
import 'package:get/get.dart';

class CustomAlertDialog {
  static void show(
      {required BuildContext context,
      required String message,
      required AlertType type,
      required VoidCallback onTap}) {
    showDialog(
      barrierDismissible: false,
      context: context,
      builder: (context) {
        return LayoutBuilder(
          builder: (context, constraints) {
            if (constraints.maxWidth > 600) {
              // Render web version
              return _buildWebAlertDialog(context, message, type, onTap);
            } else {
              // Render mobile version
              return _buildMobileAlertDialog(context, message, type, onTap);
            }
          },
        );
      },
    );
  }

  static Widget _buildMobileAlertDialog(BuildContext context, String message, AlertType type, VoidCallback onTap) {
    return AlertDialog(
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          (type == AlertType.warning)
              ? const Icon(
                  Icons.warning_rounded,
                  color: Colors.red,
                  size: 50,
                )
              : const Icon(
                  Icons.check_circle,
                  color: Colors.green,
                  size: 50,
                ),
          const SizedBox(height: 10),
          Text(
            message,
            textAlign: TextAlign.center,
            style: TextStyle(
              color: Theme.of(context).colorScheme.onPrimary,
              fontSize: 16,
               decoration: TextDecoration.none, 
            ),
          ),
          const SizedBox(height: 20),
         Flexible(
                    child: ElevatedButton(
                      onPressed: onTap,
                      style: ElevatedButton.styleFrom(
                        backgroundColor: (type == AlertType.warning)
                            ? Colors.red.shade200
                            : Colors.green.shade200,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                      child: Text(
                        "45".tr,
                        style: const TextStyle(fontSize: 14),
                      ),
                    ),
                  ),
        ],
      ),
    );
  }

  static Widget _buildWebAlertDialog(BuildContext context, String message, AlertType type, VoidCallback onTap) {
    return Center(
      child: Container(
        width: MediaQuery.of(context).size.width * 0.3, // Adjust width for web
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.primary,
          borderRadius: BorderRadius.circular(15),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            (type == AlertType.warning)
                ? const Icon(
                    Icons.warning_rounded,
                    color: Colors.red,
                    size: 50,
                  )
                : const Icon(
                    Icons.check_circle,
                    color: Colors.green,
                    size: 50,
                  ),
            const SizedBox(height: 10),
            Text(
              message,
              textAlign: TextAlign.center,
              style: TextStyle(
                color: Theme.of(context).colorScheme.onPrimary,
                fontSize: 16,
                 decoration: TextDecoration.none, 
              ),
            ),
            const SizedBox(height: 20),
            ElevatedButton(
              onPressed: onTap,
              style: ElevatedButton.styleFrom(
                minimumSize: const Size(double.infinity, 50),
                padding: const EdgeInsets.symmetric(vertical: 10),
                backgroundColor: (type == AlertType.warning) ? Colors.red.shade200 : Colors.green.shade200,
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(10),
                ),
              ),
              child: Text(
                "45".tr,
                style: const TextStyle(fontSize: 16),
              ),
            ),
          ],
        ),
      ),
    );
  }
}


enum AlertType { comfirmation, warning }
