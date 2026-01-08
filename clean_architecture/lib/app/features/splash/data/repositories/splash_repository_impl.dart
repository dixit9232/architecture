import '../../../../core/error/exceptions.dart';
import '../../../../core/error/failures.dart';
import '../../../../core/result/result.dart';
import '../../domain/entities/splash_status.dart';
import '../../domain/repositories/splash_repository.dart';
import '../datasources/splash_datasource.dart';

/// Implementation of SplashRepository.
/// Handles data operations and error mapping.
class SplashRepositoryImpl implements SplashRepository {
  final SplashDataSource _dataSource;

  SplashRepositoryImpl(this._dataSource);

  @override
  Future<Result<SplashStatus>> initializeApp() async {
    try {
      final result = await _dataSource.initializeApp();
      return Success(result.toEntity());
    } on ServerException catch (e) {
      return Error(ServerFailure(message: e.message, code: e.code));
    } on NetworkException catch (e) {
      return Error(NetworkFailure(message: e.message, code: e.code));
    } catch (e) {
      return Error(UnknownFailure(message: e.toString()));
    }
  }

  @override
  Stream<int> getSplashTimerStream({required int durationSeconds}) {
    return _dataSource.getTimerStream(durationSeconds: durationSeconds);
  }

  @override
  Future<Result<bool>> checkAuthentication() async {
    try {
      final isAuthenticated = await _dataSource.isAuthenticated();
      return Success(isAuthenticated);
    } catch (e) {
      return Error(UnknownFailure(message: e.toString()));
    }
  }
}
