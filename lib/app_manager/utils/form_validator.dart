import 'package:flutter/Material.dart';
import 'package:form_field_validator/form_field_validator.dart' as fv;

class AppFormValidator {
  AppFormValidator._();

  static final passwordValidator = fv.MultiValidator([
    fv.RequiredValidator(errorText: 'Password is required'),
    fv.MinLengthValidator(8,
        errorText: 'Password must be at least 8 characters long'),
    fv.PatternValidator(r'(?=.*?[#?!@$%^&*-])',
        errorText: 'Password must have at least one special character')
  ]);
  static final loginPassValidation = fv.MultiValidator([
    fv.RequiredValidator(errorText: 'Password is required'),
  ]);

  static fv.FormFieldValidator<String> confirmPasswordValidator(
      TextEditingController passwordController) {
    return (value) {
      if (value == null || value.isEmpty) {
        return 'Confirm password is required';
      }
      if (value != passwordController.text) {
        return 'Passwords do not match';
      }
      return null;
    };
  }

  static final emailValidator = fv.MultiValidator([
    fv.RequiredValidator(errorText: 'Email is required'),
    fv.EmailValidator(errorText: 'Enter a valid email address'),
  ]);

  static final flatOwnerValidator =
      fv.RequiredValidator(errorText: 'Name is required');
  static final flatNoValidator =
      fv.RequiredValidator(errorText: 'Flat Number is required');

  static final mobileNumberValidator = fv.MultiValidator([
    fv.RequiredValidator(errorText: 'Mobile number is required'),
    fv.PatternValidator(r'^[1-9]\d{9}$',
        errorText: 'Mobile number must be 10 digits\nand not start with 0'),
  ]);

  // Validators for different ID types
  static final aadhaarValidator = fv.MultiValidator([
    fv.RequiredValidator(errorText: 'Aadhaar number is required'),
    fv.PatternValidator(r'^\d{12}$', errorText: 'Aadhaar must be 12 digits'),
  ]);

  static final panValidator = fv.MultiValidator([
    fv.RequiredValidator(errorText: 'PAN is required'),
    fv.PatternValidator(r'^[A-Z]{5}[0-9]{4}[A-Z]{1}$', errorText: 'PAN must be 10 characters (e.g. ABCDE1234F)'),
  ]);

  static final dlValidator = fv.MultiValidator([
    fv.RequiredValidator(errorText: 'DL is required'),
    fv.PatternValidator(r'^[A-Za-z0-9]{15}$', errorText: 'DL must be 15 alphanumeric characters'),
  ]);

  static final passportValidator = fv.MultiValidator([
    fv.RequiredValidator(errorText: 'Passport is required'),
    fv.PatternValidator(r'^[A-Za-z0-9]{8}$', errorText: 'Passport must be 8 alphanumeric characters'),
  ]);

  static final voterIdValidator = fv.MultiValidator([
    fv.RequiredValidator(errorText: 'Voter Id is required'),
    fv.PatternValidator(r'^[A-Za-z0-9]{10}$', errorText: 'Voter Id must be 10 alphanumeric characters'),
  ]);

  static final otherIdValidator =
      fv.RequiredValidator(errorText: 'ID is required');
}
