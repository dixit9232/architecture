import '../../../../core/error/exceptions.dart';
import '../../../login/data/models/user_model.dart';
import '../models/signup_request_model.dart';

/// Abstract data source for signup operations.
abstract class SignupDataSource {
  /// Registers a new user.
  Future<UserModel> signup(SignupRequestModel request);

  /// Checks if email is available.
  Future<bool> isEmailAvailable(String email);
}

/// Dummy implementation of signup data source for development.
class DummySignupDataSource implements SignupDataSource {
  // Simulated registered emails
  final Set<String> _registeredEmails = {'test@example.com'};

  @override
  Future<UserModel> signup(SignupRequestModel request) async {
    // Simulate network delay
    await Future.delayed(const Duration(seconds: 2));

    // Validate request
    if (request.name.isEmpty) {
      throw const ServerException(
        message: 'Name is required',
        code: 'VALIDATION_ERROR',
        statusCode: 400,
      );
    }

    if (request.email.isEmpty) {
      throw const ServerException(
        message: 'Email is required',
        code: 'VALIDATION_ERROR',
        statusCode: 400,
      );
    }

    if (request.password.isEmpty || request.password.length < 6) {
      throw const ServerException(
        message: 'Password must be at least 6 characters',
        code: 'VALIDATION_ERROR',
        statusCode: 400,
      );
    }

    // Check if email already exists
    if (_registeredEmails.contains(request.email.toLowerCase())) {
      throw const ServerException(
        message: 'Email already registered',
        code: 'EMAIL_EXISTS',
        statusCode: 409,
      );
    }

    // Simulate successful registration
    _registeredEmails.add(request.email.toLowerCase());

    return UserModel(
      id: 'user_${DateTime.now().millisecondsSinceEpoch}',
      email: request.email,
      name: request.name,
      createdAt: DateTime.now(),
    );
  }

  @override
  Future<bool> isEmailAvailable(String email) async {
    // Simulate network delay
    await Future.delayed(const Duration(milliseconds: 500));

    return !_registeredEmails.contains(email.toLowerCase());
  }
}
