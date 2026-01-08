/// Placeholder file for validation rules.
/// This file will contain reusable validation rule definitions.
///
/// Example rules to be implemented:
/// - EmailRule
/// - PasswordRule
/// - RequiredRule
/// - MinLengthRule
/// - MaxLengthRule
/// - PatternRule

/// Base validation rule interface.
abstract class ValidationRule<T> {
  /// Error message to display when validation fails.
  String get errorMessage;

  /// Validates the input and returns true if valid.
  bool isValid(T? value);
}

/// Placeholder for required field rule.
abstract class RequiredRule<T> extends ValidationRule<T> {
  @override
  String get errorMessage => 'This field is required';
}

/// Placeholder for email validation rule.
abstract class EmailRule extends ValidationRule<String> {
  @override
  String get errorMessage => 'Please enter a valid email address';
}

/// Placeholder for password validation rule.
abstract class PasswordRule extends ValidationRule<String> {
  @override
  String get errorMessage => 'Password does not meet requirements';
}

/// Placeholder for minimum length rule.
abstract class MinLengthRule extends ValidationRule<String> {
  final int minLength;

  MinLengthRule(this.minLength);

  @override
  String get errorMessage => 'Minimum length is $minLength characters';
}

/// Placeholder for maximum length rule.
abstract class MaxLengthRule extends ValidationRule<String> {
  final int maxLength;

  MaxLengthRule(this.maxLength);

  @override
  String get errorMessage => 'Maximum length is $maxLength characters';
}
