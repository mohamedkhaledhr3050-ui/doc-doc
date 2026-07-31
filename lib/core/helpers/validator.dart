import 'package:doc_doc/core/resources/app_strings.dart';

class Validators {
  static String? validateEmail(String? value) {
    if (value == null || value.isEmpty) {
      return AppStrings.emailIsRequired;
    }
    final emailRegex = RegExp(r'^[\w-.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!emailRegex.hasMatch(value)) {
      return AppStrings.plsEnterValidEmail;
    }
    return null;
  }

  static String? validatePassword(String? value) {
    if (value == null || value.isEmpty) {
      return AppStrings.passwordIsRequired;
    }

    final passwordRegex = RegExp(r'^(?=.*[A-Z])(?=.*[!@#\$&*~]).{8,}$');

    if (value.length < 8) {
      return AppStrings.passwordCheckLength;
    }

    if (!passwordRegex.hasMatch(value)) {
      return AppStrings.passwordCheckRegex;
    }

    return null;
  }


  static String? validateName(String? value) {
    if (value == null || value.isEmpty) {
      return AppStrings.nameIsRequired;
    }
    if (value.length < 2) {
      return AppStrings.nameIsTooShot;
    }
    return null;
  }

  static String? validatePhone(String? value) {
    if (value == null || value.isEmpty) {
      return AppStrings.phoneIsRequired;
    }
    final phoneRegex = RegExp(r'^(010|011|012|015)\d{8}$');

    if (!phoneRegex.hasMatch(value)) {
      return AppStrings.plsEnterValidPhone;
    }
    return null;
  }

  static String? validateConfirmPassword(String? value, String password) {
    if (value == null || value.isEmpty) {
      return AppStrings.passwordIsRequired;
    }
    if (value != password) {
      return AppStrings.passwordsDoNotMatch;
    }
    return null;
  }
}