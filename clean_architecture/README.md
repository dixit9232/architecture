# Clean Architecture Flutter Template

A **production-ready Flutter starter template** based on **Clean Architecture principles** with **GetX** for state management, dependency injection, and navigation.

## 🏗️ Architecture Overview

This project follows Clean Architecture principles with four primary layers:

```
lib/
├── app/
│   ├── core/           # Cross-cutting concerns
│   ├── features/       # Feature modules
│   ├── shared/         # Shared UI components
│   └── routes/         # Navigation & routing
├── config/             # App configuration
└── main.dart           # App entry point
```

### Layer Responsibilities

| Layer | Responsibility |
|-------|---------------|
| **Presentation** | UI + State Management |
| **Domain** | Business Rules & Use Cases |
| **Data** | Data Sources & Repositories |
| **Core** | Cross-cutting Concerns |

## 📁 Folder Structure

### Core Layer (`app/core/`)

Cross-cutting concerns independent of features:

```
core/
├── error/          # Failures & Exceptions
├── result/         # Result/Either type
├── usecases/       # Base use case definitions
├── utils/          # Async & Stream utilities
├── validation/     # Validation abstractions
└── network/        # Network utilities
```

### Features (`app/features/`)

Each feature is fully isolated with Clean Architecture layers:

```
feature_name/
├── presentation/   # UI + Controllers + State
│   ├── view/
│   ├── controller/
│   └── state/
├── domain/         # Business logic
│   ├── entities/
│   ├── repositories/
│   └── usecases/
├── data/           # Data implementation
│   ├── models/
│   ├── datasources/
│   └── repositories/
└── binding/        # Dependency injection
```

### Shared Layer (`app/shared/`)

Reusable UI components and utilities:

```
shared/
├── widgets/        # Common widgets
├── styles/         # Theme, colors, text styles
├── strings/        # Centralized static strings
└── utils/          # Shared utilities
```

### Configuration (`config/`)

```
config/
├── app_config.dart     # Environment configuration
├── api_config.dart     # API endpoints & settings
└── feature_flags.dart  # Feature toggles
```

## 🚀 Features

### Implemented Features

- ✅ **Splash Screen** - With timer stream & initialization
- ✅ **Login** - Email/password authentication
- ✅ **Signup** - User registration

### Architecture Features

- ✅ **Clean Architecture** - Layered, dependency-inverted
- ✅ **GetX Integration** - State, DI, Navigation
- ✅ **Dummy APIs** - Simulated network calls
- ✅ **Error Handling** - Centralized failure system
- ✅ **Async Handling** - Future + Stream support
- ✅ **Time-based Streams** - Splash timer, countdowns
- ✅ **Feature Modularization** - Isolated feature modules
- ✅ **Static Strings** - Centralized text management
- ✅ **Validation Structure** - Validation layer ready

## 🔧 Getting Started

### Prerequisites

- Flutter SDK (3.10.0 or higher)
- Dart SDK (3.0 or higher)

### Installation

1. Clone the repository
2. Install dependencies:

```bash
flutter pub get
```

3. Run the app:

```bash
flutter run
```

### Running on Different Platforms

```bash
# Android
flutter run -d android

# iOS
flutter run -d ios

# Web
flutter run -d chrome

# Windows
flutter run -d windows
```

## 📱 Test Credentials

For testing the login functionality with dummy API:

- **Email:** `test@example.com`
- **Password:** `password123`

## 🏛️ Clean Architecture Principles

### Dependency Rule

Inner layers must not depend on outer layers:

```
Presentation → Domain ← Data
                ↑
              Core
```

### Key Principles

1. **Framework Independence** - Domain layer has no Flutter/GetX dependencies
2. **Testability** - Each layer can be tested in isolation
3. **Separation of Concerns** - Clear responsibility boundaries
4. **Dependency Inversion** - Abstractions in domain, implementations in data

## 📦 Dependencies

```yaml
dependencies:
  flutter:
    sdk: flutter
  get: ^4.7.2  # State management, DI, Navigation
```

## 🔄 Data Flow

```
1. User Action (View)
    ↓
2. Controller calls Use Case
    ↓
3. Use Case calls Repository
    ↓
4. Repository calls Data Source
    ↓
5. Data Source returns data/throws exception
    ↓
6. Repository maps to Result<T>
    ↓
7. Use Case returns Result<T>
    ↓
8. Controller updates State
    ↓
9. View rebuilds (Obx)
```

## 🧪 Error Handling

Errors are handled through a centralized failure system:

```dart
// Data layer catches exceptions
try {
  final result = await dataSource.getData();
  return Success(result);
} on ServerException catch (e) {
  return Error(ServerFailure(message: e.message));
}

// Presentation layer handles results
result.when(
  success: (data) => updateUI(data),
  error: (failure) => showError(failure.message),
);
```

## 📝 Static Strings

All strings are centralized in `shared/strings/`:

```dart
// Usage
Text(AuthStrings.loginButton)
Text(ErrorStrings.invalidCredentials)
Text(AppStrings.appName)
```

## 🛠️ Extending the Template

### Adding a New Feature

1. Create feature folder: `features/new_feature/`
2. Add domain layer (entities, repositories, use cases)
3. Add data layer (models, datasources, repository impl)
4. Add presentation layer (view, controller, state)
5. Create binding for dependency injection
6. Add route in `app_pages.dart`

### Adding a New Use Case

```dart
class MyUseCase implements AsyncUseCase<ReturnType, Params> {
  final MyRepository _repository;
  
  MyUseCase(this._repository);
  
  @override
  Future<Result<ReturnType>> call(Params params) async {
    return await _repository.myMethod(params);
  }
}
```

## ⚖️ Pros and Cons of Clean Architecture

### ✅ Pros (Advantages)

| Advantage | Description |
|-----------|-------------|
| **Separation of Concerns** | Each layer has a single responsibility, making code easier to understand and maintain |
| **Testability** | Business logic (Domain layer) can be unit tested without UI, database, or network dependencies |
| **Framework Independence** | Domain layer is pure Dart—no Flutter, GetX, or third-party dependencies—making it portable |
| **Scalability** | Easy to add new features without affecting existing code; ideal for large teams |
| **Maintainability** | Changes in one layer don't ripple through the entire codebase |
| **Dependency Inversion** | High-level modules don't depend on low-level modules; both depend on abstractions |
| **Parallel Development** | Teams can work on different layers simultaneously without conflicts |
| **Reusability** | Domain entities and use cases can be reused across platforms (Flutter, web, server) |
| **Clear Data Flow** | Unidirectional data flow makes debugging and tracing issues easier |
| **Easy Refactoring** | Can swap implementations (e.g., change database, API client) without touching business logic |

### ❌ Cons (Disadvantages)

| Disadvantage | Description |
|--------------|-------------|
| **Boilerplate Code** | Requires many files/classes for even simple features (entities, models, repositories, use cases, controllers, views) |
| **Steep Learning Curve** | Beginners may find it overwhelming to understand all layers and their interactions |
| **Over-Engineering for Small Apps** | Overkill for simple apps, MVPs, or prototypes with limited functionality |
| **Development Speed** | Initial development is slower due to the structured approach and abstraction layers |
| **File Navigation** | Jumping between many files across layers can be tedious |
| **Mapper Overhead** | Requires mapping between entities and models, leading to repetitive code |
| **Complexity** | May introduce unnecessary complexity for teams unfamiliar with the pattern |
| **Initial Setup Time** | Setting up the architecture from scratch takes significant time |

---

## 🔄 Alternative Architectures & When to Use Them

Different architectures can address Clean Architecture's cons depending on your project needs:

### 1. **MVC (Model-View-Controller)**

```
┌─────────┐     ┌────────────┐     ┌───────┐
│  Model  │◄────│ Controller │────►│ View  │
└─────────┘     └────────────┘     └───────┘
```

| Aspect | Details |
|--------|---------|
| **Best For** | Simple apps, beginners, rapid prototyping |
| **Resolves** | Boilerplate, learning curve, over-engineering |
| **Trade-off** | Less scalable, tighter coupling |
| **Flutter Example** | Basic StatefulWidget with setState |

---

### 2. **MVVM (Model-View-ViewModel)**

```
┌─────────┐     ┌───────────┐     ┌───────┐
│  Model  │◄────│ ViewModel │◄───►│ View  │
└─────────┘     └───────────┘     └───────┘
                      │
                 (Data Binding)
```

| Aspect | Details |
|--------|---------|
| **Best For** | Medium apps with reactive UI requirements |
| **Resolves** | Simpler than Clean, good separation, reactive |
| **Trade-off** | ViewModel can become bloated (God ViewModel) |
| **Flutter Example** | Provider, Riverpod, GetX (simpler setup) |

---

### 3. **MVP (Model-View-Presenter)**

```
┌─────────┐     ┌───────────┐     ┌───────┐
│  Model  │◄────│ Presenter │────►│ View  │
└─────────┘     └───────────┘     └───────┘
                      │
                 (Interface)
```

| Aspect | Details |
|--------|---------|
| **Best For** | Legacy projects, apps needing high testability |
| **Resolves** | Testability without full Clean Architecture overhead |
| **Trade-off** | View interface boilerplate |
| **Flutter Example** | Presenter pattern with interface contracts |

---

### 4. **BLoC (Business Logic Component)**

```
┌─────────┐     ┌───────┐     ┌───────┐
│ Events  │────►│ BLoC  │────►│States │
└─────────┘     └───────┘     └───────┘
                    │
              (Streams/Rx)
```

| Aspect | Details |
|--------|---------|
| **Best For** | Complex state management, event-driven apps |
| **Resolves** | Predictable state, excellent for complex flows |
| **Trade-off** | Still has boilerplate (events, states), learning curve |
| **Flutter Example** | flutter_bloc package |

---

### 5. **Feature-First / Modular Architecture**

```
features/
├── auth/
│   ├── auth_page.dart
│   ├── auth_controller.dart
│   └── auth_service.dart
├── home/
│   ├── home_page.dart
│   ├── home_controller.dart
│   └── home_service.dart
```

| Aspect | Details |
|--------|---------|
| **Best For** | Medium to large apps wanting modularity without strict layers |
| **Resolves** | Reduces boilerplate while maintaining feature isolation |
| **Trade-off** | Less rigid rules, may lead to inconsistency |
| **Flutter Example** | GetX simple pattern, Riverpod feature-first |

---

### 6. **Vertical Slice Architecture**

```
features/
├── create_order/
│   ├── create_order_handler.dart    # Contains ALL logic for this slice
│   ├── create_order_request.dart
│   └── create_order_response.dart
├── get_orders/
│   ├── get_orders_handler.dart
│   └── get_orders_response.dart
```

| Aspect | Details |
|--------|---------|
| **Best For** | Large apps with many independent features |
| **Resolves** | Each feature is self-contained; minimal cross-feature dependencies |
| **Trade-off** | May have code duplication across slices |
| **Flutter Example** | Each feature as a complete vertical slice |

---

### 7. **Hexagonal Architecture (Ports & Adapters)**

```
           ┌──────────────────────┐
           │    Application       │
           │    (Use Cases)       │
           └──────────┬───────────┘
                      │
    ┌─────────────────┼─────────────────┐
    │                 │                 │
┌───▼───┐         ┌───▼───┐         ┌───▼───┐
│ Port  │         │ Port  │         │ Port  │
│ (API) │         │ (DB)  │         │ (UI)  │
└───┬───┘         └───┬───┘         └───┬───┘
    │                 │                 │
┌───▼───┐         ┌───▼───┐         ┌───▼───┐
│Adapter│         │Adapter│         │Adapter│
│(REST) │         │(SQLite│         │(Flutter│
└───────┘         └───────┘         └────────┘
```

| Aspect | Details |
|--------|---------|
| **Best For** | Enterprise apps needing maximum flexibility and testability |
| **Resolves** | Ultimate framework independence, highly testable |
| **Trade-off** | Even more abstraction than Clean Architecture |
| **Flutter Example** | Similar to Clean but with explicit port/adapter terminology |

---

## 📊 Architecture Comparison Matrix

| Criteria | Clean | MVC | MVVM | MVP | BLoC | Feature-First | Vertical Slice | Hexagonal |
|----------|-------|-----|------|-----|------|---------------|----------------|-----------|
| **Boilerplate** | High | Low | Medium | Medium | High | Low | Medium | High |
| **Learning Curve** | Steep | Easy | Medium | Medium | Steep | Easy | Medium | Steep |
| **Scalability** | ⭐⭐⭐⭐⭐ | ⭐⭐ | ⭐⭐⭐ | ⭐⭐⭐ | ⭐⭐⭐⭐ | ⭐⭐⭐⭐ | ⭐⭐⭐⭐⭐ | ⭐⭐⭐⭐⭐ |
| **Testability** | ⭐⭐⭐⭐⭐ | ⭐⭐ | ⭐⭐⭐⭐ | ⭐⭐⭐⭐ | ⭐⭐⭐⭐⭐ | ⭐⭐⭐ | ⭐⭐⭐⭐ | ⭐⭐⭐⭐⭐ |
| **Small Apps** | ❌ | ✅ | ✅ | ✅ | ❌ | ✅ | ❌ | ❌ |
| **Large Apps** | ✅ | ❌ | ✅ | ✅ | ✅ | ✅ | ✅ | ✅ |
| **Team Size** | Large | Small | Medium | Medium | Medium | Any | Large | Large |
| **Dev Speed** | Slow | Fast | Medium | Medium | Medium | Fast | Medium | Slow |

---

## 🎯 When to Choose What?

| Scenario | Recommended Architecture |
|----------|-------------------------|
| **MVP/Prototype** | MVC, Feature-First |
| **Solo Developer, Small App** | MVVM, Feature-First |
| **Medium App, Small Team** | MVVM, BLoC |
| **Large App, Multiple Teams** | Clean, Vertical Slice, Hexagonal |
| **Enterprise/Long-term Maintenance** | Clean, Hexagonal |
| **Complex State Management** | BLoC, Clean |
| **Maximum Testability** | Clean, Hexagonal, MVP |
| **Rapid Development** | MVC, Feature-First |
| **Code Reuse Across Platforms** | Clean, Hexagonal |

---

## 💡 Hybrid Approach Recommendation

For most **medium to large Flutter apps**, consider a **Hybrid Approach**:

```
┌────────────────────────────────────────────────────┐
│                    Presentation                     │
│              (GetX/BLoC/Riverpod)                  │
├────────────────────────────────────────────────────┤
│                      Domain                         │
│    (Use Cases - only for complex business logic)   │
├────────────────────────────────────────────────────┤
│                       Data                          │
│          (Repositories + Data Sources)             │
└────────────────────────────────────────────────────┘
```

**Key Simplifications:**
- Skip use cases for simple CRUD operations (call repository directly)
- Use entities as models (no separate mapping for simple data)
- Create use cases only when business logic is complex
- Maintain feature-based organization

This gives you **80% of Clean Architecture benefits with 50% less boilerplate**!

---

## 📄 License

This project is available for use as a starter template.

## 🤝 Contributing

Feel free to contribute to improve this template!

---

Built with ❤️ using Flutter and Clean Architecture
