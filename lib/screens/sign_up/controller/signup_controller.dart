import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hms/core/base/baseController.dart';
import '../service/signup_service.dart';

class SignUpController extends BaseController {
  final SignupService _signUpService = SignupService();

  // Form controllers
  final userNameController = TextEditingController();
  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  final roleC = TextEditingController();
  // Form key
  final formKey = GlobalKey<FormState>();

  final RxBool acceptTerms = false.obs;

  @override
  void onClose() {
    userNameController.dispose();
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    super.onClose();
  }

  // Toggle terms acceptance
  void toggleTermsAcceptance(bool? value) {
    acceptTerms.value = value ?? false;
  }

  // Validate username
  String? validateUsername(String? value) {
    if (value == null || value.isEmpty) {
      return 'Username is required';
    }
    if (!GetUtils.isUsername(value)) {
      return 'Username must be at least 3 characters (letters, numbers, underscore only)';
    }
    return null;
  }

  // Validate name
  String? validateName(String? value) {
    if (value == null || value.isEmpty) {
      return 'Name is required';
    }
    if (value.length < 2) {
      return 'Name must be at least 2 characters';
    }
    return null;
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
    if (!GetUtils.isLengthGreaterThan(value, 5)) {
      return 'Password must be at least 6 characters';
    }
    return null;
  }

  // Validate confirm password
  String? validateConfirmPassword(String? value) {
    if (value == null || value.isEmpty) {
      return 'Confirm password is required';
    }
    if (value != passwordController.text) {
      return 'Passwords do not match';
    }
    return null;
  }

  // Sign up function
  Future<void> signUp() async {
    if (!formKey.currentState!.validate()) {
      return;
    }

    if (!acceptTerms.value) {
      showErrorMessage(message: 'Please accept the terms and conditions');
      return;
    }

    try {
      setLoadingState(true);

      var body = {
        "userId": 0,
        'email': emailController.text.trim(),
        'password': passwordController.text,
        'name': nameController.text.trim(),
        'userName': userNameController.text.trim(),
        // Ensure role goes in CAPITAL format as requested
        "roles": [roleC.text.trim().toUpperCase()],
      };

      final response = await _signUpService.signup(body);

      if (response) {
        showSuccessMessage(
          message: 'Account created successfully! Please login.',
        );

        // Navigate back to login
        Get.back();
      } else {
        showErrorMessage(message: 'An error occurred during signup');
      }
    } catch (e) {
      showErrorMessage(message: 'An error occurred during signup');
    } finally {
      setLoadingState(false);
    }
  }

  // Navigate back to login
  void goToLogin() {
    Get.back();
  }
}
