import 'package:dartz/dartz.dart';

/// Base exception class for the application
abstract class AppException implements Exception {
  final String message;
  final String? code;

  const AppException(this.message, [this.code]);

  @override
  String toString() => 'AppException: $message';
}

/// Network related exceptions
class NetworkException extends AppException {
  const NetworkException(super.message, [super.code]);
}

class ServerException extends AppException {
  const ServerException(super.message, [super.code]);
}

class TimeoutException extends AppException {
  const TimeoutException(super.message, [super.code]);
}

/// Data related exceptions
class DataException extends AppException {
  const DataException(super.message, [super.code]);
}

class CacheException extends AppException {
  const CacheException(super.message, [super.code]);
}

/// Authentication related exceptions
class AuthException extends AppException {
  const AuthException(super.message, [super.code]);
}

/// Generic failure class for functional programming
abstract class Failure {
  final String message;
  final String? code;

  const Failure(this.message, [this.code]);
}

class NetworkFailure extends Failure {
  const NetworkFailure(super.message, [super.code]);
}

class ServerFailure extends Failure {
  const ServerFailure(super.message, [super.code]);
}

class CacheFailure extends Failure {
  const CacheFailure(super.message, [super.code]);
}

class AuthFailure extends Failure {
  const AuthFailure(super.message, [super.code]);
}

/// Type alias for Either with Failure
typedef Result<T> = Either<Failure, T>; 