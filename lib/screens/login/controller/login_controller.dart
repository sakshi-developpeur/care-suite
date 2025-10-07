import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hms/app_manager/getx_snackbar.dart';
import 'package:hms/core/base/baseController.dart';
import 'package:hms/core/routes/app_routes.dart';
import '../service/auth_service.dart';

class LoginController extends BaseController {
  final AuthService _authService = AuthService();

  // Form controllers
  final emailController = TextEditingController();
  final passwordController = TextEditingController();

  // Form key
  final formKey = GlobalKey<FormState>();

  @override
  void onClose() {
    emailController.dispose();
    passwordController.dispose();
    super.onClose();
  }

  // Validate email
  String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return 'Email is required';
    }
    if (!GetUtils.isEmail(value)) {
      return 'Please enter a valid email';
    }
    return null;
  }

  // Validate password
  String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Password is required';
    }
    if (!GetUtils.isLengthGreaterOrEqual(value, 6)) {
      return 'Password must be at least 6 characters';
    }
    return null;
  }

  // Login function
  Future<void> login() async {
    if (!formKey.currentState!.validate()) {
      return;
    }

    try {
      final success = await _authService.login(
        emailController.text.trim(),
        passwordController.text,
      );

      if (success) {
        showSuccessMessage(message: 'Login successful');

        Get.offAllNamed(AppRoutes.dashboard);
      }
    } catch (e) {
      showErrorMessage(message: 'An unexpected error occurred');
    } finally {}
  }

  // Navigate to sign up
  void goToSignUp() {
    Get.toNamed(AppRoutes.signup);
  }

  // Forgot password
  void forgotPassword() {
    Get.showSnackbar(
      Ui.defaultSnackBar(message: 'Forgot password not available yet'),
    );
  }
}
