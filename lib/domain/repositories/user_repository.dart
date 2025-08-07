import '../entities/user_entity.dart';
import '../../core/exceptions/app_exceptions.dart';

/// Abstract repository interface for User operations
/// This defines the contract that any implementation must follow
abstract class UserRepository {
  /// Get all users
  Future<Result<List<UserEntity>>> getUsers();
  
  /// Get user by ID
  Future<Result<UserEntity>> getUserById(int id);
  
  /// Create a new user
  Future<Result<UserEntity>> createUser(UserEntity user);
  
  /// Update an existing user
  Future<Result<UserEntity>> updateUser(UserEntity user);
  
  /// Delete a user
  Future<Result<void>> deleteUser(int id);
} 