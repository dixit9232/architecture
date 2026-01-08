import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/result/result.dart';
import '../../../login/domain/entities/user.dart';
import '../../domain/entities/signup_credentials.dart';
import '../../domain/repositories/signup_repository.dart';
import '../datasources/signup_datasource.dart';
import '../models/signup_request_model.dart';

/// Implementation of SignupRepository.
/// Handles data operations and error mapping.
class SignupRepositoryImpl implements SignupRepository {
  final SignupDataSource _dataSource;

  SignupRepositoryImpl(this._dataSource);

  @override
  Future<Result<User>> signup(SignupCredentials credentials) async {
    try {
      // Validate passwords match
      if (!credentials.passwordsMatch) {
        return const Error(
          ValidationFailure(
            message: 'Passwords do not match',
            code: 'PASSWORD_MISMATCH',
          ),
        );
      }

      final request = SignupRequestModel(
        name: credentials.name,
        email: credentials.email,
        password: credentials.password,
      );

      final userModel = await _dataSource.signup(request);
      return Success(userModel.toEntity());
    } on ServerException catch (e) {
      if (e.code == 'EMAIL_EXISTS') {
        return Error(AuthFailure(message: e.message, code: e.code));
      }
      return Error(ServerFailure(message: e.message, code: e.code));
    } on NetworkException catch (e) {
      return Error(NetworkFailure(message: e.message, code: e.code));
    } catch (e) {
      return Error(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Result<bool>> isEmailAvailable(String email) async {
    try {
      final isAvailable = await _dataSource.isEmailAvailable(email);
      return Success(isAvailable);
    } catch (e) {
      return Error(UnknownFailure(message: e.toString()));
    }
  }
}
