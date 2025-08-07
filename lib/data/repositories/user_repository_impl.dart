import 'package:dartz/dartz.dart';
import '../../domain/entities/user_entity.dart';
import '../../domain/repositories/user_repository.dart';
import '../../core/exceptions/app_exceptions.dart';
import '../datasources/user_remote_datasource.dart';
import '../models/user_model.dart';

/// Implementation of UserRepository
/// Connects domain layer with data layer
class UserRepositoryImpl implements UserRepository {
  final UserRemoteDataSource remoteDataSource;

  const UserRepositoryImpl(this.remoteDataSource);

  @override
  Future<Result<List<UserEntity>>> getUsers() async {
    try {
      final userModels = await remoteDataSource.getUsers();
      final userEntities = userModels.map((model) => model.toEntity()).toList();
      return Right(userEntities);
    } on AppException catch (e) {
      return Left(_mapExceptionToFailure(e));
    } catch (e) {
      return Left(ServerFailure('Unexpected error: ${e.toString()}'));
    }
  }

  @override
  Future<Result<UserEntity>> getUserById(int id) async {
    try {
      final userModel = await remoteDataSource.getUserById(id);
      final userEntity = userModel.toEntity();
      return Right(userEntity);
    } on AppException catch (e) {
      return Left(_mapExceptionToFailure(e));
    } catch (e) {
      return Left(ServerFailure('Unexpected error: ${e.toString()}'));
    }
  }

  @override
  Future<Result<UserEntity>> createUser(UserEntity user) async {
    try {
      final userModel = UserModel.fromEntity(user);
      final createdUserModel = await remoteDataSource.createUser(userModel);
      final createdUserEntity = createdUserModel.toEntity();
      return Right(createdUserEntity);
    } on AppException catch (e) {
      return Left(_mapExceptionToFailure(e));
    } catch (e) {
      return Left(ServerFailure('Unexpected error: ${e.toString()}'));
    }
  }

  @override
  Future<Result<UserEntity>> updateUser(UserEntity user) async {
    try {
      final userModel = UserModel.fromEntity(user);
      final updatedUserModel = await remoteDataSource.updateUser(userModel);
      final updatedUserEntity = updatedUserModel.toEntity();
      return Right(updatedUserEntity);
    } on AppException catch (e) {
      return Left(_mapExceptionToFailure(e));
    } catch (e) {
      return Left(ServerFailure('Unexpected error: ${e.toString()}'));
    }
  }

  @override
  Future<Result<void>> deleteUser(int id) async {
    try {
      await remoteDataSource.deleteUser(id);
      return const Right(null);
    } on AppException catch (e) {
      return Left(_mapExceptionToFailure(e));
    } catch (e) {
      return Left(ServerFailure('Unexpected error: ${e.toString()}'));
    }
  }

  /// Map AppException to Failure
  Failure _mapExceptionToFailure(AppException exception) {
    if (exception is NetworkException) {
      return NetworkFailure(exception.message, exception.code);
    } else if (exception is ServerException) {
      return ServerFailure(exception.message, exception.code);
    } else if (exception is AuthException) {
      return AuthFailure(exception.message, exception.code);
    } else if (exception is TimeoutException) {
      return NetworkFailure(exception.message, exception.code);
    } else {
      return ServerFailure(exception.message, exception.code);
    }
  }
} 