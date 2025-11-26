import '../constants/app_strings.dart';

/// Utility class for form validation
class Validators {
  Validators._();

  /// Validates if a field is not empty
  static String? required(String? value, [String? fieldName]) {
    if (value == null || value.trim().isEmpty) {
      return fieldName != null
          ? '$fieldName ${AppStrings.fieldRequired}'
          : AppStrings.fieldRequired;
    }
    return null;
  }

  /// Validates email format
  static String? email(String? value) {
    if (value == null || value.isEmpty) {
      return AppStrings.fieldRequired;
    }

    final emailRegex = RegExp(
      r'^[a-zA-Z0-9._%+-]+@[a-zA-Z0-9.-]+\.[a-zA-Z]{2,}$',
    );

    if (!emailRegex.hasMatch(value)) {
      return AppStrings.invalidEmail;
    }

    return null;
  }

  /// Validates phone number format (Indonesian)
  static String? phone(String? value) {
    if (value == null || value.isEmpty) {
      return AppStrings.fieldRequired;
    }

    // Remove spaces and dashes
    final cleanedValue = value.replaceAll(RegExp(r'[\s-]'), '');

    // Indonesian phone number regex (08xx or +628xx or 628xx)
    final phoneRegex = RegExp(r'^(\+62|62|0)[0-9]{9,12}$');

    if (!phoneRegex.hasMatch(cleanedValue)) {
      return AppStrings.invalidPhone;
    }

    return null;
  }

  /// Validates password length
  static String? password(String? value, {int minLength = 6}) {
    if (value == null || value.isEmpty) {
      return AppStrings.fieldRequired;
    }

    if (value.length < minLength) {
      return AppStrings.passwordTooShort;
    }

    return null;
  }

  /// Validates password confirmation
  static String? confirmPassword(String? value, String? originalPassword) {
    if (value == null || value.isEmpty) {
      return AppStrings.fieldRequired;
    }

    if (value != originalPassword) {
      return AppStrings.passwordNotMatch;
    }

    return null;
  }

  /// Validates minimum length
  static String? minLength(String? value, int length, [String? fieldName]) {
    if (value == null || value.isEmpty) {
      return AppStrings.fieldRequired;
    }

    if (value.length < length) {
      return '${fieldName ?? 'Field'} minimal $length karakter';
    }

    return null;
  }

  /// Validates maximum length
  static String? maxLength(String? value, int length, [String? fieldName]) {
    if (value != null && value.length > length) {
      return '${fieldName ?? 'Field'} maksimal $length karakter';
    }

    return null;
  }
}
