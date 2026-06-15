import 'package:flutter/foundation.dart';

class ApiConstants {
  static const bool isProduction = true;

  static const String _devBaseUrlAndroid = "http://127.0.0.1:5001";
  static const String _devBaseUrlIosWeb = "http://localhost:5001";
  static const String _prodBaseUrl = "https://bharatnova-api.vercel.app";

  static String get baseUrl {
    if (isProduction) {
      return _prodBaseUrl;
    }
    if (kIsWeb) {
      return _devBaseUrlIosWeb;
    }
    switch (defaultTargetPlatform) {
      case TargetPlatform.android:
        return _devBaseUrlAndroid;
      case TargetPlatform.iOS:
      case TargetPlatform.macOS:
      case TargetPlatform.windows:
      case TargetPlatform.linux:
      default:
        return _devBaseUrlIosWeb;
    }
  }

  static const String _postsPath = "/api/posts";
  static String get postsUrl => "$baseUrl$_postsPath";
}
