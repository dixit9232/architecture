/// Base validator interface.
/// Implementations should provide actual validation logic.
abstract class Validator<T> {
  /// Validates the input and returns a validation result.
  ValidationResult validate(T input);
}

/// Validation result containing success status and error messages.
class ValidationResult {
  final bool isValid;
  final Map<String, String> errors;

  const ValidationResult._({required this.isValid, this.errors = const {}});

  /// Creates a successful validation result.
  factory ValidationResult.valid() => const ValidationResult._(isValid: true);

  /// Creates a failed validation result with errors.
  factory ValidationResult.invalid(Map<String, String> errors) =>
      ValidationResult._(isValid: false, errors: errors);

  /// Gets the error message for a specific field.
  String? getError(String field) => errors[field];

  /// Returns true if a specific field has an error.
  bool hasError(String field) => errors.containsKey(field);
}

/// Field validator for individual field validation.
abstract class FieldValidator<T> {
  /// The name of the field being validated.
  final String fieldName;

  const FieldValidator(this.fieldName);

  /// Validates the field value and returns an error message if invalid.
  /// Returns null if valid.
  String? validate(T? value);
}

/// Composite validator for combining multiple validators.
class CompositeValidator<T> extends Validator<T> {
  final List<FieldValidator<dynamic>> validators;

  CompositeValidator(this.validators);

  @override
  ValidationResult validate(T input) {
    // Placeholder for composite validation logic
    // Subclasses should implement specific validation
    return ValidationResult.valid();
  }
}
