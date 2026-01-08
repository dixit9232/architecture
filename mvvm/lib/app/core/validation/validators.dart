/// Base validator interface
/// All validators should implement this interface
abstract class Validator<T> {
  /// Validate the input and return error message if invalid
  /// Returns null if valid
  String? validate(T? value);
}

/// Composite validator to chain multiple validators
class CompositeValidator<T> implements Validator<T> {
  final List<Validator<T>> validators;

  CompositeValidator(this.validators);

  @override
  String? validate(T? value) {
    for (final validator in validators) {
      final error = validator.validate(value);
      if (error != null) return error;
    }
    return null;
  }
}

/// Required field validator placeholder
class RequiredValidator implements Validator<String> {
  final String fieldName;

  RequiredValidator(this.fieldName);

  @override
  String? validate(String? value) {
    if (value == null || value.trim().isEmpty) {
      return '$fieldName is required';
    }
    return null;
  }
}

/// Email validator placeholder
class EmailValidator implements Validator<String> {
  @override
  String? validate(String? value) {
    if (value == null || value.isEmpty) return null;
    
    // Basic email regex pattern
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!emailRegex.hasMatch(value)) {
      return 'Please enter a valid email address';
    }
    return null;
  }
}

/// Password validator placeholder
class PasswordValidator implements Validator<String> {
  final int minLength;

  PasswordValidator({this.minLength = 8});

  @override
  String? validate(String? value) {
    if (value == null || value.isEmpty) return null;
    
    if (value.length < minLength) {
      return 'Password must be at least $minLength characters';
    }
    return null;
  }
}

/// Min length validator
class MinLengthValidator implements Validator<String> {
  final int minLength;
  final String fieldName;

  MinLengthValidator(this.fieldName, this.minLength);

  @override
  String? validate(String? value) {
    if (value == null || value.isEmpty) return null;
    
    if (value.length < minLength) {
      return '$fieldName must be at least $minLength characters';
    }
    return null;
  }
}

/// Max length validator
class MaxLengthValidator implements Validator<String> {
  final int maxLength;
  final String fieldName;

  MaxLengthValidator(this.fieldName, this.maxLength);

  @override
  String? validate(String? value) {
    if (value == null || value.isEmpty) return null;
    
    if (value.length > maxLength) {
      return '$fieldName must be at most $maxLength characters';
    }
    return null;
  }
}

/// Match validator for confirming passwords
class MatchValidator implements Validator<String> {
  final String Function() otherValue;
  final String message;

  MatchValidator(this.otherValue, this.message);

  @override
  String? validate(String? value) {
    if (value == null || value.isEmpty) return null;
    
    if (value != otherValue()) {
      return message;
    }
    return null;
  }
}
