import 'package:fluttertoast/fluttertoast.dart';
import 'package:flutter/material.dart';

/// Utility class for showing toast messages.
class ToastUtil {
  /// Shows a simple toast message (no BuildContext required).
  static void show(String message,
      {Color? backgroundColor,
      Color? textColor,
      ToastGravity gravity = ToastGravity.BOTTOM,
      int timeInSec = 2,
      double fontSize = 16.0}) {
    Fluttertoast.showToast(
      msg: message,
      toastLength: Toast.LENGTH_SHORT,
      gravity: gravity,
      timeInSecForIosWeb: timeInSec,
      backgroundColor: backgroundColor ?? Colors.black87,
      textColor: textColor ?? Colors.white,
      fontSize: fontSize,
    );
  }

  /// Shows a custom widget toast (requires BuildContext).
  static void showCustom(BuildContext context, Widget child,
      {ToastGravity gravity = ToastGravity.BOTTOM,
      Duration duration = const Duration(seconds: 2)}) {
    final fToast = FToast();
    fToast.init(context);
    fToast.showToast(
      child: child,
      gravity: gravity,
      toastDuration: duration,
    );
  }

  /// Cancels all toasts.
  static void cancel() {
    Fluttertoast.cancel();
  }
}
