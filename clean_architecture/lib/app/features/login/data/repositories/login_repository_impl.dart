import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/result/result.dart';
import '../../domain/entities/login_credentials.dart';
import '../../domain/entities/user.dart';
import '../../domain/repositories/login_repository.dart';
import '../datasources/login_datasource.dart';
import '../models/login_request_model.dart';

/// Implementation of LoginRepository.
/// Handles data operations and error mapping.
class LoginRepositoryImpl implements LoginRepository {
  final LoginDataSource _dataSource;

  LoginRepositoryImpl(this._dataSource);

  @override
  Future<Result<User>> login(LoginCredentials credentials) async {
    try {
      final request = LoginRequestModel(
        email: credentials.email,
        password: credentials.password,
      );

      final response = await _dataSource.login(request);
      return Success(response.user.toEntity());
    } on ServerException catch (e) {
      if (e.statusCode == 401) {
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
  Future<Result<void>> logout() async {
    try {
      await _dataSource.logout();
      return const Success(null);
    } catch (e) {
      return Error(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Future<Result<User?>> getCurrentUser() async {
    try {
      final user = await _dataSource.getCurrentUser();
      return Success(user?.toEntity());
    } catch (e) {
      return Error(UnknownFailure(message: e.toString()));
    }
  }
}
