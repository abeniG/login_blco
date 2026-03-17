import 'package:flutter/material.dart';

class AppLogger {
  static void log(String message) {
    debugPrint("APP_LOG: $message");
  }
}
