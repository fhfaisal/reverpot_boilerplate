import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../network/dio_client.dart';
import '../../data/datasources/user_remote_datasource.dart';
import '../../data/repositories/user_repository_impl.dart';
import '../../domain/repositories/user_repository.dart';
import '../../domain/usecases/get_users_usecase.dart';

part 'providers.g.dart';

/// Dio Client Provider
@riverpod
DioClient dioClient(Ref ref) {
  return DioClient();
}

/// User Remote Data Source Provider
@riverpod
UserRemoteDataSource userRemoteDataSource(Ref ref) {
  final dioClient = ref.watch(dioClientProvider);
  return UserRemoteDataSourceImpl(dioClient);
}

/// User Repository Provider
@riverpod
UserRepository userRepository(Ref ref) {
  final remoteDataSource = ref.watch(userRemoteDataSourceProvider);
  return UserRepositoryImpl(remoteDataSource);
}

/// Get Users Use Case Provider
@riverpod
GetUsersUseCase getUsersUseCase(Ref ref) {
  final repository = ref.watch(userRepositoryProvider);
  return GetUsersUseCase(repository);
}

