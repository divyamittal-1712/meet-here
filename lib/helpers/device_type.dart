import 'dart:io' show Platform;

import 'package:flutter/foundation.dart';

String getDeviceType() {
  if (kIsWeb) {
    return "web";
  } else if (Platform.isAndroid) {
    return "2";
  } else if (Platform.isIOS) {
    return "1";
  } else if (Platform.isWindows) {
    return "windows";
  } else if (Platform.isMacOS) {
    return "macos";
  } else if (Platform.isLinux) {
    return "linux";
  } else {
    return "unknown";
  }
}

