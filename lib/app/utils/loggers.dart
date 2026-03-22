import 'package:flutter/foundation.dart';

void printWarning(String text) {
  if (kDebugMode) {
    debugPrint('\x1B[33m$text\x1B[0m');
  }
}

void printError(String text) {
  if (kDebugMode) {
    debugPrint('\x1B[31m$text\x1B[0m');
  }
}

void printInfo(String text) {
  if (kDebugMode) {
    debugPrint('\x1B[34m$text\x1B[0m');
  }
}

void printSuccess(String text) {
  if (kDebugMode) {
    debugPrint('\x1B[32m$text\x1B[0m');
  }
}

void normalPrint(String text) {
  if (kDebugMode) {
    debugPrint(text);
  }
}
