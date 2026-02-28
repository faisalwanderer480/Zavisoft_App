import 'package:flutter/material.dart';
import '../helpers/navigation_service.dart';

class ErrorMessageHandler {
  static void showErrorToast(dynamic error) {
    final context = NavigationService.navigatorKey.currentContext;
    if (context == null) return;

    String message = 'Something went wrong';

    if (error is Exception) {
      message = error.toString().replaceAll('Exception: ', '');
    } else if (error is String) {
      message = error;
    }

    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(
        content: Text(message),
        backgroundColor: const Color(0xFFF44336),
        behavior: SnackBarBehavior.floating,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
        margin: const EdgeInsets.all(16),
      ),
    );
  }
}
