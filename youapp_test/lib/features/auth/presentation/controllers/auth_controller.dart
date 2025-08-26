import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../../core/navigation/app_routes.dart';
import '../../../../data/repositories/auth_repository.dart';

class AuthController extends GetxController {
  AuthController(this._auth);
  final AuthRepository _auth;

  final emailC = TextEditingController();
  final passC = TextEditingController();
  final usernameC = TextEditingController();

  var busy = false.obs;
  var error = ''.obs;

  Future<void> login() async {
    error('');
    busy(true);
    try {
      await _auth.login(email: emailC.text.trim(), password: passC.text);
      Get.offAllNamed(AppRoutes.profile, arguments: {'username': usernameC.text.trim().isEmpty ? '@johndoe' : usernameC.text.trim()});
    } catch (e) {
      error(e.toString());
      Get.snackbar('Login failed', error.value, snackPosition: SnackPosition.BOTTOM);
    } finally { busy(false); }
  }

  Future<void> register() async {
    error('');
    busy(true);
    try {
      await _auth.register(
        email: emailC.text.trim(),
        username: usernameC.text.trim(),
        password: passC.text,
      );
      await login(); // auto-login after register
    } catch (e) {
      error(e.toString());
      Get.snackbar('Register failed', error.value, snackPosition: SnackPosition.BOTTOM);
    } finally { busy(false); }
  }

  Future<void> logout() async {
    await _auth.logout();
    Get.offAllNamed(AppRoutes.login);
  }

  @override
  void onClose() {
    emailC.dispose(); passC.dispose(); usernameC.dispose();
    super.onClose();
  }
}