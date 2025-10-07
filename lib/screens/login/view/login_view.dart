import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:hms/app_manager/myButton.dart';
import 'package:hms/app_manager/my_text_field.dart';
import 'package:hms/app_manager/utils/app_color.dart';
import 'package:hms/app_manager/common/my_text_theme.dart';
import 'package:hms/core/base/baseController.dart';
import 'package:hms/core/value/dimension.dart';
import '../controller/login_controller.dart';

class LoginView extends BasePage<LoginController> {
  const LoginView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.scaffoldBackground,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: AppPaddings.symmetric(h: 24, v: 0),
          child: Form(
            key: controller.formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Spacing.h(60),
                _buildHeader(),
                Spacing.h(40),
                _buildLoginForm(),
                Spacing.h(24),
                _buildForgotPassword(),
                Spacing.h(32),
                _buildLoginButton(),
                Spacing.h(32),
                _buildSignUpSection(),
                Spacing.h(20),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          children: [
            Icon(Icons.local_hospital, size: 40, color: AppColor.primaryColor),
            Spacing.w(12),
            Text(
              'HMS',
              style: MyTextTheme.extraLargeBCB.copyWith(
                color: AppColor.primaryColor,
              ),
            ),
          ],
        ),
        Spacing.h(8),
        Text(
          'Hospital Management System',
          style: MyTextTheme.mediumBCN.copyWith(color: AppColor.textTertiary),
        ),
        Spacing.h(32),
        Text(
          'Welcome Back!',
          style: MyTextTheme.veryLarge20.copyWith(color: AppColor.textPrimary),
        ),
        Spacing.h(8),
        Text(
          'Please sign in to your account',
          style: MyTextTheme.mediumBCN.copyWith(color: AppColor.textTertiary),
        ),
      ],
    );
  }

  Widget _buildLoginForm() {
    return Column(
      children: [
        MyTextField(
          controller: controller.emailController,
          headerText: 'Email',
          hintText: 'Enter your email',
          prefixIcon: Icon(Icons.email_outlined, color: AppColor.primaryColor),
          validator: controller.validateEmail,
        ),
        Spacing.h(20),
        MyTextField(
          controller: controller.passwordController,
          headerText: 'Password',
          hintText: 'Enter your password',
          isPasswordField: true,
          prefixIcon: Icon(Icons.lock_outlined, color: AppColor.primaryColor),
          validator: controller.validatePassword,
        ),
      ],
    );
  }

  Widget _buildForgotPassword() {
    return Align(
      alignment: Alignment.centerRight,
      child: TextButton(
        onPressed: controller.forgotPassword,
        child: Text(
          'Forgot Password?',
          style: MyTextTheme.smallBCB.copyWith(color: AppColor.primaryColor),
        ),
      ),
    );
  }

  Widget _buildLoginButton() {
    return Obx(
      () => MyElevatedButton(
        text: 'Sign In',
        onPressed: controller.isLoading ? () {} : controller.login,
        backgroundColor: AppColor.primaryColor,
        textColor: AppColor.surfaceColor,
        icon: controller.isLoading
            ? SizedBox(
                width: 20,
                height: 20,
                child: CircularProgressIndicator(
                  strokeWidth: 2,
                  valueColor: AlwaysStoppedAnimation<Color>(
                    AppColor.surfaceColor,
                  ),
                ),
              )
            : Icon(Icons.login, color: AppColor.surfaceColor, size: 20),
      ),
    );
  }

  Widget _buildSignUpSection() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          "Don't have an account? ",
          style: MyTextTheme.smallBCN.copyWith(color: AppColor.textTertiary),
        ),
        TextButton(
          onPressed: controller.goToSignUp,
          child: Text(
            'Sign Up',
            style: MyTextTheme.smallBCB.copyWith(color: AppColor.primaryColor),
          ),
        ),
      ],
    );
  }
}
