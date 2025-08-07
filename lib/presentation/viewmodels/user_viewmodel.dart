import 'package:riverpod_annotation/riverpod_annotation.dart';
import '../../domain/entities/user_entity.dart';
import '../../core/exceptions/app_exceptions.dart';
import '../../core/di/providers.dart';

part 'user_viewmodel.g.dart';

/// ViewModel for user-related operations
/// Handles the business logic and state management for user views
@riverpod
class UserViewModel extends _$UserViewModel {
  @override
  Future<List<UserEntity>> build() async {
    // Initial state - return empty list
    return [];
  }

  /// Get all users
  Future<void> getUsers() async {
    state = const AsyncValue.loading();
    
    try {
      final getUsersUseCase = ref.read(getUsersUseCaseProvider);
      final result = await getUsersUseCase.execute();
      
      result.fold(
        (failure) {
          state = AsyncValue.error(
            failure.message,
            StackTrace.current,
          );
        },
        (users) {
          state = AsyncValue.data(users);
        },
      );
    } catch (e) {
      state = AsyncValue.error(
        'Unexpected error occurred',
        StackTrace.current,
      );
    }
  }

  /// Refresh users
  Future<void> refreshUsers() async {
    await getUsers();
  }

  /// Get user by ID from current state
  UserEntity? getUserById(int id) {
    final users = state.value;
    if (users == null) return null;
    
    try {
      return users.firstWhere((user) => user.id == id);
    } catch (e) {
      return null;
    }
  }

  /// Check if users are loading
  bool get isLoading => state.isLoading;

  /// Check if there's an error
  bool get hasError => state.hasError;

  /// Get error message
  String? get errorMessage {
    final error = state.error;
    if (error is Failure) {
      return error.message;
    }
    return error?.toString();
  }

  /// Get users count
  int get usersCount => state.value?.length ?? 0;

  /// Check if users list is empty
  bool get isEmpty => usersCount == 0;
} 