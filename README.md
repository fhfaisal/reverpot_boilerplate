# Flutter MVVM Boilerplate

A complete Flutter project boilerplate that demonstrates clean architecture using **MVVM pattern** with modern Flutter development tools and libraries.

## 🚀 Features

- **Riverpod (hooks)** for state management
- **GoRouter** for navigation and routing
- **Dio** for HTTP requests with interceptors
- **MVVM Architecture** pattern
- **Freezed** for immutable models and unions
- **Either** pattern for functional error handling
- **Dependency Injection** using Riverpod providers
- **Clean Architecture** with proper separation of concerns
- **Type-safe** code with comprehensive error handling
- **Modern UI** with Material Design 3

## 📁 Project Structure

```
lib/
├── core/
│   ├── constants/
│   │   └── app_constants.dart          # App-wide constants
│   ├── exceptions/
│   │   └── app_exceptions.dart         # Custom exceptions and failures
│   ├── network/
│   │   ├── dio_client.dart             # Dio HTTP client with interceptors
│   │   └── api_endpoints.dart          # API endpoints configuration
│   └── di/
│       └── providers.dart              # Dependency injection providers
├── data/
│   ├── models/
│   │   └── user_model.dart             # Data models with JSON serialization
│   ├── datasources/
│   │   └── user_remote_datasource.dart # Remote data source for API calls
│   └── repositories/
│       └── user_repository_impl.dart   # Repository implementations
├── domain/
│   ├── entities/
│   │   └── user_entity.dart            # Business entities
│   ├── repositories/
│   │   └── user_repository.dart        # Repository interfaces
│   └── usecases/
│       └── get_users_usecase.dart      # Business logic use cases
├── presentation/
│   ├── viewmodels/
│   │   └── user_viewmodel.dart         # ViewModels for state management
│   ├── views/
│   │   └── user_page.dart              # UI pages/screens
│   └── widgets/
│       ├── user_card.dart              # Reusable UI components
│       ├── loading_widget.dart         # Loading state widget
│       └── error_widget.dart           # Error state widget
├── routes/
│   └── app_router.dart                 # Navigation configuration
└── main.dart                           # App entry point
```

## 🏗️ Architecture Overview

### MVVM Pattern
- **Model**: Data models and entities
- **View**: UI components and pages
- **ViewModel**: Business logic and state management

### Clean Architecture Layers
1. **Presentation Layer**: UI, ViewModels, and Widgets
2. **Domain Layer**: Business logic, entities, and use cases
3. **Data Layer**: Data sources, repositories, and models

### Data Flow
```
UI → ViewModel → UseCase → Repository → DataSource → API
```

## 🛠️ Getting Started

### Prerequisites
- Flutter SDK (3.8.1 or higher)
- Dart SDK (3.8.1 or higher)

### Installation

1. **Clone the repository**
   ```bash
   git clone <repository-url>
   cd flutter_bloc_boilerplate
   ```

2. **Install dependencies**
   ```bash
   flutter pub get
   ```

3. **Generate code**
   ```bash
   flutter packages pub run build_runner build --delete-conflicting-outputs
   ```

4. **Run the app**
   ```bash
   flutter run
   ```

## 📱 Example Features

### User Management
- **Fetch Users**: GET `/users` API call
- **User Details**: Display user information in cards
- **Error Handling**: Comprehensive error states
- **Loading States**: Loading indicators and refresh functionality

### Navigation
- **Home Page**: Landing page with app information
- **Users Page**: List of users with pull-to-refresh
- **Error Page**: 404 handling for invalid routes

## 🔧 Configuration

### API Configuration
Update the API base URL in `lib/core/constants/app_constants.dart`:

```dart
static const String baseUrl = 'https://your-api-url.com';
```

### Adding New Features

1. **Create Entity** in `domain/entities/`
2. **Create Model** in `data/models/` with Freezed
3. **Create Repository Interface** in `domain/repositories/`
4. **Create Data Source** in `data/datasources/`
5. **Create Repository Implementation** in `data/repositories/`
6. **Create Use Case** in `domain/usecases/`
7. **Create ViewModel** in `presentation/viewmodels/`
8. **Create View** in `presentation/views/`
9. **Add Provider** in `core/di/providers.dart`
10. **Add Route** in `routes/app_router.dart`

## 📦 Dependencies

### Core Dependencies
- `flutter_riverpod`: State management
- `riverpod_annotation`: Code generation for Riverpod
- `go_router`: Navigation and routing
- `dio`: HTTP client for API requests
- `dartz`: Functional programming utilities

### Development Dependencies
- `build_runner`: Code generation
- `freezed`: Immutable models and unions
- `json_serializable`: JSON serialization
- `riverpod_generator`: Riverpod code generation

## 🎨 UI Components

### UserCard
- Displays user information in a beautiful card format
- Shows avatar, name, username, contact info, address, and company
- Responsive design with proper spacing and typography

### LoadingWidget
- Centered loading spinner with customizable message
- Consistent loading state across the app

### ErrorWidget
- Error display with retry functionality
- User-friendly error messages

## 🔄 State Management

### Riverpod Providers
- **DioClient**: HTTP client instance
- **UserRemoteDataSource**: API data source
- **UserRepository**: Repository implementation
- **GetUsersUseCase**: Business logic
- **UserViewModel**: UI state management

### AsyncValue States
- **Loading**: Shows loading indicator
- **Data**: Displays the actual data
- **Error**: Shows error message with retry option

## 🚦 Error Handling

### Exception Types
- `NetworkException`: Network-related errors
- `ServerException`: Server-side errors
- `AuthException`: Authentication errors
- `TimeoutException`: Request timeout errors

### Failure Pattern
Uses the `Either` pattern for functional error handling:
```dart
typedef Result<T> = Either<Failure, T>;
```

## 🧪 Testing

The project includes a basic test structure. To run tests:

```bash
flutter test
```

## 📝 Code Generation

The project uses code generation for:
- **Freezed**: Immutable models and unions
- **JSON Serialization**: Model serialization
- **Riverpod**: Provider generation

To regenerate code after changes:
```bash
flutter packages pub run build_runner build --delete-conflicting-outputs
```

## 🔄 Hot Reload

For development with hot reload:
```bash
flutter packages pub run build_runner watch
```

## 📱 Platform Support

- ✅ Android
- ✅ iOS
- ✅ Web
- ✅ macOS
- ✅ Windows
- ✅ Linux

## 🤝 Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests if applicable
5. Submit a pull request

## 📄 License

This project is licensed under the MIT License - see the LICENSE file for details.

## 🙏 Acknowledgments

- [Riverpod](https://riverpod.dev/) for state management
- [GoRouter](https://pub.dev/packages/go_router) for navigation
- [Dio](https://pub.dev/packages/dio) for HTTP requests
- [Freezed](https://pub.dev/packages/freezed) for immutable models
- [Dartz](https://pub.dev/packages/dartz) for functional programming

---

**Happy Coding! 🚀**
