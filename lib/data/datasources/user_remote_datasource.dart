import '../../core/network/dio_client.dart';
import '../../core/network/api_endpoints.dart';
import '../../core/exceptions/app_exceptions.dart';
import '../models/user_model.dart';

/// Remote data source for user operations
/// Handles all API calls related to users
abstract class UserRemoteDataSource {
  Future<List<UserModel>> getUsers();
  Future<UserModel> getUserById(int id);
  Future<UserModel> createUser(UserModel user);
  Future<UserModel> updateUser(UserModel user);
  Future<void> deleteUser(int id);
}

class UserRemoteDataSourceImpl implements UserRemoteDataSource {
  final DioClient dioClient;

  const UserRemoteDataSourceImpl(this.dioClient);

  @override
  Future<List<UserModel>> getUsers() async {
    try {
      final response = await dioClient.get(ApiEndpoints.users);
      
      if (response.statusCode == 200) {
        final List<dynamic> data = response.data;
        return data.map((json) => UserModel.fromJson(json)).toList();
      } else {
        throw const ServerException('Failed to get users');
      }
    } on AppException {
      rethrow;
    } catch (e) {
      throw const NetworkException('Unexpected error occurred');
    }
  }

  @override
  Future<UserModel> getUserById(int id) async {
    try {
      final response = await dioClient.get(ApiEndpoints.userById(id));
      
      if (response.statusCode == 200) {
        return UserModel.fromJson(response.data);
      } else {
        throw const ServerException('Failed to get user');
      }
    } on AppException {
      rethrow;
    } catch (e) {
      throw const NetworkException('Unexpected error occurred');
    }
  }

  @override
  Future<UserModel> createUser(UserModel user) async {
    try {
      final response = await dioClient.post(
        ApiEndpoints.users,
        data: user.toJson(),
      );
      
      if (response.statusCode == 201) {
        return UserModel.fromJson(response.data);
      } else {
        throw const ServerException('Failed to create user');
      }
    } on AppException {
      rethrow;
    } catch (e) {
      throw const NetworkException('Unexpected error occurred');
    }
  }

  @override
  Future<UserModel> updateUser(UserModel user) async {
    try {
      final response = await dioClient.put(
        ApiEndpoints.userById(user.id),
        data: user.toJson(),
      );
      
      if (response.statusCode == 200) {
        return UserModel.fromJson(response.data);
      } else {
        throw const ServerException('Failed to update user');
      }
    } on AppException {
      rethrow;
    } catch (e) {
      throw const NetworkException('Unexpected error occurred');
    }
  }

  @override
  Future<void> deleteUser(int id) async {
    try {
      final response = await dioClient.delete(ApiEndpoints.userById(id));
      
      if (response.statusCode != 204) {
        throw const ServerException('Failed to delete user');
      }
    } on AppException {
      rethrow;
    } catch (e) {
      throw const NetworkException('Unexpected error occurred');
    }
  }
} 