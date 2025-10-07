import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:get/get.dart';
import 'package:hms/app_manager/myButton.dart';
import 'package:hms/app_manager/my_appbar.dart';
import 'package:hms/app_manager/my_text_field.dart';
import 'package:hms/app_manager/utils/app_color.dart';
import 'package:hms/app_manager/common/my_text_theme.dart';
import 'package:hms/core/base/baseController.dart';
import 'package:hms/core/value/dimension.dart';
import '../controller/signup_controller.dart';

class SignUpView extends BasePage<SignUpController> {
  const SignUpView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColor.scaffoldBackground,
      // appBar: AppBar(
      //   backgroundColor: AppColor.scaffoldBackground,
      //   elevation: 0,
      //   leading: IconButton(
      //     onPressed: controller.goToLogin,
      //     icon: Icon(
      //       Icons.arrow_back_ios,
      //       color: AppColor.textPrimary,
      //       size: 20.sp,
      //     ),
      //   ),
      // ),
      appBar: MyAppbar(title: 'Create Account', centerTile: true),
      body: SafeArea(
        child: SingleChildScrollView(
          padding: AppPaddings.symmetric(h: 24, v: 0),
          child: Form(
            key: controller.formKey,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Spacing.h(20),
                _buildHeader(),
                Spacing.h(32),
                _buildSignUpForm(),
                Spacing.h(20),
                _buildTermsAndConditions(),
                Spacing.h(32),
                _buildSignUpButton(),
                Spacing.h(32),
                _buildLoginSection(),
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
            Icon(
              Icons.local_hospital,
              size: 32.sp,
              color: AppColor.primaryColor,
            ),
            Spacing.w(12),
            Text(
              'HMS',
              style: MyTextTheme.veryLargeBCB.copyWith(
                color: AppColor.primaryColor,
              ),
            ),
          ],
        ),
        Spacing.h(24),
        Text(
          'Create Account',
          style: MyTextTheme.veryLarge20.copyWith(color: AppColor.textPrimary),
        ),
        Spacing.h(8),
        Text(
          'Please fill in the form to continue',
          style: MyTextTheme.mediumBCN.copyWith(color: AppColor.textTertiary),
        ),
      ],
    );
  }

  Widget _buildSignUpForm() {
    return Column(
      children: [
        MyTextField(
          controller: controller.userNameController,
          headerText: 'Username',
          hintText: 'Enter your username',
          prefixIcon: Icon(Icons.person_outlined, color: AppColor.primaryColor),
          validator: controller.validateUsername,
        ),
        Spacing.h(20),
        MyTextField(
          controller: controller.nameController,
          headerText: 'Full Name',
          hintText: 'Enter your full name',
          prefixIcon: Icon(Icons.badge_outlined, color: AppColor.primaryColor),
          validator: controller.validateName,
        ),
        Spacing.h(20),
        MyTextField(
          controller: controller.emailController,
          headerText: 'Email Address',
          hintText: 'Enter your email',
          keyboardType: TextInputType.emailAddress,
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
        Spacing.h(20),
        MyTextField(
          controller: controller.confirmPasswordController,
          headerText: 'Confirm Password',
          hintText: 'Confirm your password',
          isPasswordField: true,
          prefixIcon: Icon(Icons.lock_outlined, color: AppColor.primaryColor),
          validator: controller.validateConfirmPassword,
        ),
        Spacing.h(20),
        MyTextField(
          controller: controller.roleC,
          headerText: 'Role',
          hintText: 'Enter your role',
          prefixIcon: Icon(Icons.work_outlined, color: AppColor.primaryColor),
        ),
      ],
    );
  }

  Widget _buildTermsAndConditions() {
    return Obx(
      () => Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Checkbox(
            value: controller.acceptTerms.value,
            onChanged: controller.toggleTermsAcceptance,
            activeColor: AppColor.primaryColor,
            materialTapTargetSize: MaterialTapTargetSize.shrinkWrap,
          ),
          Expanded(
            child: Padding(
              padding: AppPaddings.only(top: 12),
              child: RichText(
                text: TextSpan(
                  children: [
                    TextSpan(
                      text: 'I agree to the ',
                      style: MyTextTheme.smallBCN.copyWith(
                        color: AppColor.textTertiary,
                      ),
                    ),
                    TextSpan(
                      text: 'Terms and Conditions',
                      style: MyTextTheme.smallBCB.copyWith(
                        color: AppColor.primaryColor,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                    TextSpan(
                      text: ' and ',
                      style: MyTextTheme.smallBCN.copyWith(
                        color: AppColor.textTertiary,
                      ),
                    ),
                    TextSpan(
                      text: 'Privacy Policy',
                      style: MyTextTheme.smallBCB.copyWith(
                        color: AppColor.primaryColor,
                        decoration: TextDecoration.underline,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSignUpButton() {
    return Obx(
      () => MyElevatedButton(
        text: 'Create Account',
        onPressed: controller.isLoading ? () {} : controller.signUp,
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
            : Icon(Icons.person_add, color: AppColor.surfaceColor, size: 20),
      ),
    );
  }

  Widget _buildLoginSection() {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          'Already have an account? ',
          style: MyTextTheme.smallBCN.copyWith(color: AppColor.textTertiary),
        ),
        TextButton(
          onPressed: controller.goToLogin,
          child: Text(
            'Sign In',
            style: MyTextTheme.smallBCB.copyWith(color: AppColor.primaryColor),
          ),
        ),
      ],
    );
  }
}
