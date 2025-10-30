import 'package:meta/meta.dart';

/// Base class for all failures in the application
@immutable
abstract class Failure {
  final String message;
  final Object? error;

  const Failure(this.message, [this.error]);

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is Failure &&
          runtimeType == other.runtimeType &&
          message == other.message;

  @override
  int get hashCode => message.hashCode;

  @override
  String toString() => message;
}

/// Network-related failures
class NetworkFailure extends Failure {
  const NetworkFailure(super.message, [super.error]);
}

/// Server-related failures
class ServerFailure extends Failure {
  const ServerFailure(super.message, [super.error]);
}

/// Authentication failures
class AuthFailure extends Failure {
  const AuthFailure(super.message, [super.error]);
}

/// Validation failures
class ValidationFailure extends Failure {
  const ValidationFailure(super.message, [super.error]);
}

/// Cache failures
class CacheFailure extends Failure {
  const CacheFailure(super.message, [super.error]);
}

/// Unknown failures
class UnknownFailure extends Failure {
  const UnknownFailure(super.message, [super.error]);
}

/// Permission denied failures
class PermissionFailure extends Failure {
  const PermissionFailure(super.message, [super.error]);
}

/// Rate limit failures
class RateLimitFailure extends Failure {
  const RateLimitFailure(super.message, [super.error]);
}

/// Feature not available failures
class UnavailableFailure extends Failure {
  const UnavailableFailure(super.message, [super.error]);
}
