import 'package:dartz/dartz.dart';
import '../entities/user_entity.dart';
import '../repositories/user_repository.dart';
import '../../core/exceptions/app_exceptions.dart';

/// Use case for getting all users
/// This implements the business logic and follows the Single Responsibility Principle
class GetUsersUseCase {
  final UserRepository repository;

  const GetUsersUseCase(this.repository);

  /// Execute the use case
  /// Returns a Result containing either a list of users or a failure
  Future<Result<List<UserEntity>>> execute() async {
    try {
      return await repository.getUsers();
    } catch (e) {
      return Left(ServerFailure('Failed to get users: ${e.toString()}'));
    }
  }
} 