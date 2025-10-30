/// Base class for all exceptions in the application
abstract class AppException implements Exception {
  final String message;
  final Object? error;
  final StackTrace? stackTrace;

  const AppException(this.message, [this.error, this.stackTrace]);

  @override
  String toString() => message;
}

/// Network-related exceptions
class NetworkException extends AppException {
  const NetworkException(super.message, [super.error, super.stackTrace]);
}

/// Server-related exceptions
class ServerException extends AppException {
  final int? statusCode;

  const ServerException(super.message, [super.error, super.stackTrace])
    : statusCode = null;

  const ServerException.withStatusCode(
    String message,
    this.statusCode, [
    Object? error,
    StackTrace? stackTrace,
  ]) : super(message, error, stackTrace);

  @override
  String toString() =>
      statusCode != null ? '$message (Status: $statusCode)' : message;
}

/// Authentication exceptions
class AuthException extends AppException {
  const AuthException(super.message, [super.error, super.stackTrace]);
}

/// Validation exceptions
class ValidationException extends AppException {
  final Map<String, String>? errors;

  const ValidationException(super.message, [super.error, super.stackTrace])
    : errors = null;

  const ValidationException.withErrors(
    String message,
    this.errors, [
    Object? error,
    StackTrace? stackTrace,
  ]) : super(message, error, stackTrace);

  @override
  String toString() {
    if (errors != null && errors!.isNotEmpty) {
      final errorsList = errors!.entries
          .map((e) => '${e.key}: ${e.value}')
          .join(', ');
      return '$message ($errorsList)';
    }
    return message;
  }
}

/// Cache exceptions
class CacheException extends AppException {
  const CacheException(super.message, [super.error, super.stackTrace]);
}

/// Unknown exceptions
class UnknownException extends AppException {
  const UnknownException(super.message, [super.error, super.stackTrace]);
}

/// Permission denied exceptions
class PermissionException extends AppException {
  const PermissionException(super.message, [super.error, super.stackTrace]);
}

/// Rate limit exceptions
class RateLimitException extends AppException {
  final Duration? retryAfter;

  const RateLimitException(super.message, [super.error, super.stackTrace])
    : retryAfter = null;

  const RateLimitException.withRetryAfter(
    String message,
    this.retryAfter, [
    Object? error,
    StackTrace? stackTrace,
  ]) : super(message, error, stackTrace);

  @override
  String toString() {
    if (retryAfter != null) {
      return '$message (Retry after: ${retryAfter!.inSeconds}s)';
    }
    return message;
  }
}

/// Not found exceptions
class NotFoundException extends AppException {
  const NotFoundException(super.message, [super.error, super.stackTrace]);
}

/// Bad request exceptions
class BadRequestException extends AppException {
  const BadRequestException(super.message, [super.error, super.stackTrace]);
}

/// Forbidden exceptions
class ForbiddenException extends AppException {
  const ForbiddenException(super.message, [super.error, super.stackTrace]);
}

/// Conflict exceptions
class ConflictException extends AppException {
  const ConflictException(super.message, [super.error, super.stackTrace]);
}
