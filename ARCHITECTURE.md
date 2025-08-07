# Architecture Documentation

## Overview

This Flutter project implements a clean **MVVM (Model-View-ViewModel)** architecture pattern with proper separation of concerns and modern Flutter development practices.

## Architecture Layers

### 1. Presentation Layer (`lib/presentation/`)

**Responsibility**: UI components, user interaction, and state management.

#### Components:
- **Views** (`views/`): UI screens and pages
- **ViewModels** (`viewmodels/`): Business logic and state management using Riverpod
- **Widgets** (`widgets/`): Reusable UI components

#### Key Features:
- Uses **Riverpod AsyncNotifier** for state management
- Implements **AsyncValue** for loading, data, and error states
- Provides **pull-to-refresh** functionality
- Handles **error states** with retry options

#### Example Flow:
```
UserPage → UserViewModel → GetUsersUseCase → UserRepository → UserRemoteDataSource → API
```

### 2. Domain Layer (`lib/domain/`)

**Responsibility**: Business logic, entities, and use cases.

#### Components:
- **Entities** (`entities/`): Pure business objects
- **Repositories** (`repositories/`): Abstract interfaces for data operations
- **Use Cases** (`usecases/`): Business logic implementation

#### Key Features:
- **Pure business logic** with no dependencies on external frameworks
- **Repository pattern** for data abstraction
- **Use case pattern** for single responsibility
- **Entity objects** for domain modeling

#### Example Entity:
```dart
class UserEntity {
  final int id;
  final String name;
  final String email;
  // ... other properties
}
```

### 3. Data Layer (`lib/data/`)

**Responsibility**: Data sources, models, and repository implementations.

#### Components:
- **Models** (`models/`): Data transfer objects with JSON serialization
- **Data Sources** (`datasources/`): API and local data access
- **Repository Implementations** (`repositories/`): Concrete repository implementations

#### Key Features:
- **Freezed** for immutable models
- **JSON serialization** with code generation
- **Extension methods** for model-to-entity conversion
- **Repository implementations** connecting to data sources

#### Example Model:
```dart
@freezed
class UserModel with _$UserModel {
  const factory UserModel({
    required int id,
    required String name,
    required String email,
  }) = _UserModel;

  factory UserModel.fromJson(Map<String, dynamic> json) =>
      _$UserModelFromJson(json);
}
```

### 4. Core Layer (`lib/core/`)

**Responsibility**: Shared utilities, network configuration, and dependency injection.

#### Components:
- **Constants** (`constants/`): App-wide configuration
- **Exceptions** (`exceptions/`): Custom exception handling
- **Network** (`network/`): HTTP client and API configuration
- **DI** (`di/`): Dependency injection providers

#### Key Features:
- **Dio HTTP client** with interceptors
- **Custom exception handling** with Either pattern
- **Riverpod providers** for dependency injection
- **API endpoint configuration**

## Data Flow

### 1. User Interaction Flow
```
User taps "View Users" → GoRouter navigates → UserPage loads → UserViewModel.getUsers() called
```

### 2. Data Fetching Flow
```
UserViewModel → GetUsersUseCase → UserRepository → UserRemoteDataSource → Dio Client → API
```

### 3. Response Flow
```
API Response → Dio Client → UserRemoteDataSource → UserRepository → GetUsersUseCase → UserViewModel → UI Update
```

### 4. Error Handling Flow
```
Error occurs → Dio Interceptor → AppException → Failure → UserViewModel → Error Widget
```

## State Management

### Riverpod Providers

```dart
// Dependency injection
@riverpod
DioClient dioClient(DioClientRef ref) => DioClient();

@riverpod
UserRepository userRepository(UserRepositoryRef ref) {
  final remoteDataSource = ref.watch(userRemoteDataSourceProvider);
  return UserRepositoryImpl(remoteDataSource);
}

// ViewModel
@riverpod
class UserViewModel extends _$UserViewModel {
  @override
  Future<List<UserEntity>> build() async => [];
  
  Future<void> getUsers() async {
    state = const AsyncValue.loading();
    // ... implementation
  }
}
```

### AsyncValue States

- **Loading**: `AsyncValue.loading()`
- **Data**: `AsyncValue.data(users)`
- **Error**: `AsyncValue.error(error, stackTrace)`

## Error Handling

### Exception Hierarchy

```dart
abstract class AppException implements Exception {
  final String message;
  final String? code;
}

class NetworkException extends AppException { ... }
class ServerException extends AppException { ... }
class AuthException extends AppException { ... }
class TimeoutException extends AppException { ... }
```

### Failure Pattern

```dart
abstract class Failure {
  final String message;
  final String? code;
}

typedef Result<T> = Either<Failure, T>;
```

### Error Flow

1. **API Error** → Dio Interceptor catches
2. **AppException** → Repository converts to Failure
3. **Either<Failure, T>** → Use case returns Result
4. **AsyncValue.error()** → ViewModel sets error state
5. **Error Widget** → UI displays error with retry

## Navigation

### GoRouter Configuration

```dart
static final GoRouter router = GoRouter(
  initialLocation: home,
  routes: [
    GoRoute(
      path: home,
      name: 'home',
      builder: (context, state) => const HomePage(),
    ),
    GoRoute(
      path: users,
      name: 'users',
      builder: (context, state) => const UserPage(),
    ),
  ],
  errorBuilder: (context, state) => const ErrorPage(),
);
```

### Navigation Methods

- **Named Navigation**: `context.goNamed('users')`
- **Path Navigation**: `context.go('/users')`
- **Error Handling**: Automatic 404 page for invalid routes

## Network Layer

### Dio Client Configuration

```dart
class DioClient {
  late final Dio _dio;

  DioClient() {
    _dio = Dio(BaseOptions(
      baseUrl: ApiEndpoints.baseUrl,
      connectTimeout: Duration(milliseconds: 30000),
      receiveTimeout: Duration(milliseconds: 30000),
    ));
    _setupInterceptors();
  }
}
```

### Interceptors

1. **Request Interceptor**: Logs requests
2. **Response Interceptor**: Logs responses
3. **Error Interceptor**: Converts DioException to AppException
4. **Logging Interceptor**: Debug logging

### API Endpoints

```dart
class ApiEndpoints {
  static const String baseUrl = 'https://jsonplaceholder.typicode.com';
  static const String users = '/users';
  static String userById(int id) => '$users/$id';
}
```

## Testing Strategy

### Unit Tests
- **Use Cases**: Test business logic
- **Repository**: Test data operations
- **ViewModels**: Test state management

### Widget Tests
- **UI Components**: Test widget behavior
- **Navigation**: Test routing

### Integration Tests
- **End-to-End**: Test complete user flows

## Code Generation

### Build Runner Commands

```bash
# Generate code
flutter packages pub run build_runner build --delete-conflicting-outputs

# Watch for changes
flutter packages pub run build_runner watch
```

### Generated Files
- **Freezed**: Immutable models and unions
- **JSON Serializable**: Model serialization
- **Riverpod**: Provider generation

## Best Practices

### 1. Separation of Concerns
- Each layer has a specific responsibility
- No cross-layer dependencies
- Clear interfaces between layers

### 2. Dependency Injection
- Use Riverpod providers for DI
- Avoid direct instantiation
- Testable and maintainable

### 3. Error Handling
- Use Either pattern for functional error handling
- Comprehensive exception hierarchy
- User-friendly error messages

### 4. State Management
- Use AsyncValue for async states
- Proper loading and error states
- Reactive UI updates

### 5. Code Organization
- Feature-based folder structure
- Clear naming conventions
- Consistent file organization

## Performance Considerations

### 1. Memory Management
- Immutable models with Freezed
- Proper disposal of resources
- Efficient state updates

### 2. Network Optimization
- Request/response caching
- Connection pooling
- Timeout handling

### 3. UI Performance
- Efficient widget rebuilds
- Proper use of const constructors
- Optimized list rendering

## Security

### 1. Network Security
- HTTPS for all API calls
- Certificate pinning (if needed)
- Secure header management

### 2. Data Security
- No sensitive data in logs
- Secure storage for tokens
- Input validation

## Future Enhancements

### 1. Local Storage
- Isar database integration
- Offline-first architecture
- Data synchronization

### 2. Authentication
- JWT token management
- Biometric authentication
- Role-based access control

### 3. Analytics
- User behavior tracking
- Performance monitoring
- Error reporting

### 4. Internationalization
- Multi-language support
- RTL layout support
- Localized content

---

This architecture provides a solid foundation for scalable Flutter applications with clean code, proper separation of concerns, and modern development practices. 