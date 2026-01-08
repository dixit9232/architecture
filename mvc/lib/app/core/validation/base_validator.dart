/// Validation layer (structure only)
/// Ready for extension with actual validation logic
abstract class BaseValidator<T> {
  /// Validate the input and return validation result
  ValidationResult validate(T input);
}

/// Validation result wrapper
class ValidationResult {
  final bool isValid;
  final String? errorMessage;
  final String? fieldName;

  const ValidationResult._({
    required this.isValid,
    this.errorMessage,
    this.fieldName,
  });

  /// Create a valid result
  factory ValidationResult.valid() => const ValidationResult._(isValid: true);

  /// Create an invalid result with error message
  factory ValidationResult.invalid({
    required String message,
    String? fieldName,
  }) =>
      ValidationResult._(
        isValid: false,
        errorMessage: message,
        fieldName: fieldName,
      );
}

/// Form validation result for multiple fields
class FormValidationResult {
  final Map<String, ValidationResult> fieldResults;

  const FormValidationResult({required this.fieldResults});

  /// Check if all fields are valid
  bool get isValid => fieldResults.values.every((result) => result.isValid);

  /// Get first error message
  String? get firstError {
    for (final result in fieldResults.values) {
      if (!result.isValid) {
        return result.errorMessage;
      }
    }
    return null;
  }

  /// Get all error messages
  List<String> get allErrors {
    return fieldResults.values
        .where((result) => !result.isValid)
        .map((result) => result.errorMessage!)
        .toList();
  }

  /// Get error for specific field
  String? getFieldError(String fieldName) {
    return fieldResults[fieldName]?.errorMessage;
  }
}
