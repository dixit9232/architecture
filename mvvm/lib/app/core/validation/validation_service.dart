import '../validation/validators.dart';

/// Validation service for form validation
/// Provides centralized validation logic for the app
class ValidationService {
  ValidationService._();

  /// Validate email
  static String? validateEmail(String? value) {
    return CompositeValidator<String>([
      RequiredValidator('Email'),
      EmailValidator(),
    ]).validate(value);
  }

  /// Validate password
  static String? validatePassword(String? value) {
    return CompositeValidator<String>([
      RequiredValidator('Password'),
      PasswordValidator(minLength: 8),
    ]).validate(value);
  }

  /// Validate confirm password
  static String? validateConfirmPassword(String? value, String password) {
    return CompositeValidator<String>([
      RequiredValidator('Confirm Password'),
      MatchValidator(() => password, 'Passwords do not match'),
    ]).validate(value);
  }

  /// Validate name
  static String? validateName(String? value) {
    return CompositeValidator<String>([
      RequiredValidator('Name'),
      MinLengthValidator('Name', 2),
      MaxLengthValidator('Name', 50),
    ]).validate(value);
  }

  /// Validate required field
  static String? validateRequired(String? value, String fieldName) {
    return RequiredValidator(fieldName).validate(value);
  }
}
