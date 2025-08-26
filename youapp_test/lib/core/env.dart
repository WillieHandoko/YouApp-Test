import 'dart:io';

class Env {
  // iOS sim uses localhost, Android emulator needs 10.0.2.2
  static String get baseUrl =>
      Platform.isAndroid ? 'http://10.0.2.2:3000' : 'http://localhost:3000';
}