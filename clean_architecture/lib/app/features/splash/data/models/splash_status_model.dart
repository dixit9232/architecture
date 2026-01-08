import '../../domain/entities/splash_status.dart';

/// Data model for splash status.
/// Handles serialization and mapping to/from domain entity.
class SplashStatusModel extends SplashStatus {
  const SplashStatusModel({
    required super.isInitialized,
    required super.isAuthenticated,
    super.errorMessage,
  });

  /// Creates model from JSON.
  factory SplashStatusModel.fromJson(Map<String, dynamic> json) {
    return SplashStatusModel(
      isInitialized: json['isInitialized'] as bool? ?? false,
      isAuthenticated: json['isAuthenticated'] as bool? ?? false,
      errorMessage: json['errorMessage'] as String?,
    );
  }

  /// Converts model to JSON.
  Map<String, dynamic> toJson() {
    return {
      'isInitialized': isInitialized,
      'isAuthenticated': isAuthenticated,
      'errorMessage': errorMessage,
    };
  }

  /// Creates model from domain entity.
  factory SplashStatusModel.fromEntity(SplashStatus entity) {
    return SplashStatusModel(
      isInitialized: entity.isInitialized,
      isAuthenticated: entity.isAuthenticated,
      errorMessage: entity.errorMessage,
    );
  }

  /// Converts to domain entity.
  SplashStatus toEntity() {
    return SplashStatus(
      isInitialized: isInitialized,
      isAuthenticated: isAuthenticated,
      errorMessage: errorMessage,
    );
  }
}
