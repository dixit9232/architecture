# Flutter MVVM Starter Template

A **reusable Flutter MVVM starter template** with GetX for state management, dependency injection, and navigation.

## Features

- ✅ **MVVM Architecture** - Clean separation of concerns
- ✅ **GetX Integration** - State management, DI, and navigation
- ✅ **Multi-platform** - Android, iOS, and Web support
- ✅ **Feature-based Modularization** - Scalable folder structure
- ✅ **Dummy APIs** - Simulated backend for development
- ✅ **Centralized Error Handling** - AppException hierarchy
- ✅ **Async Handling** - Future & Stream utilities
- ✅ **Time-based Streams** - Countdown, timers, debounce
- ✅ **Validation Layer** - Extensible validator structure
- ✅ **Static Strings** - Centralized text management
- ✅ **Design System** - Colors, typography, spacing

## Project Structure

```
lib/
├── main.dart                 # App entry point
├── config/                   # App configuration
│   ├── app_config.dart       # General app settings
│   ├── api_config.dart       # API configurations
│   └── feature_flags.dart    # Feature toggles
│
└── app/
    ├── core/                 # Cross-cutting concerns
    │   ├── base/             # Base classes (BaseViewModel)
    │   ├── error/            # Exception & failure handling
    │   ├── state/            # API state wrapper
    │   ├── utils/            # Stream manager, utilities
    │   └── validation/       # Validators & validation service
    │
    ├── data/                 # Data layer
    │   ├── models/           # Data models
    │   ├── sources/          # Dummy/real data sources
    │   └── repositories/     # Repository abstractions
    │
    ├── features/             # Feature modules
    │   ├── splash/           # Splash screen feature
    │   │   ├── view/
    │   │   ├── viewmodel/
    │   │   └── binding/
    │   ├── login/            # Login feature
    │   │   ├── view/
    │   │   ├── viewmodel/
    │   │   └── binding/
    │   └── signup/           # Signup feature
    │       ├── view/
    │       ├── viewmodel/
    │       └── binding/
    │
    ├── routes/               # Navigation
    │   ├── app_routes.dart   # Route definitions
    │   └── app_pages.dart    # Page configurations
    │
    ├── bindings/             # Global bindings
    │   └── app_bindings.dart
    │
    └── shared/               # Shared resources
        ├── widgets/          # Reusable widgets
        ├── styles/           # Theme, colors, typography
        ├── strings/          # Static strings
        └── utils/            # Common utilities
```

## MVVM Architecture

| Layer     | Responsibility                        |
|-----------|---------------------------------------|
| Model     | Data structures & API mapping         |
| View      | UI only (widgets)                     |
| ViewModel | State, business logic, async handling |

### Key Principles

1. **View** - No business logic, only observes ViewModel
2. **ViewModel** - Extends `GetxController`, manages state
3. **Repository** - Abstracts data sources
4. **Binding** - Dependency injection per feature

## Getting Started

### Prerequisites

- Flutter SDK 3.10+
- Dart 3.0+

### Installation

```bash
# Clone or create project
flutter create --template=app my_app

# Install dependencies
flutter pub get

# Run the app
flutter run
```

## Usage

### Creating a New Feature

1. Create feature folder in `lib/app/features/`
2. Add View, ViewModel, and Binding
3. Register route in `app_routes.dart` and `app_pages.dart`

### Example ViewModel

```dart
class MyViewModel extends BaseViewModel {
  Future<void> loadData() async {
    await executeAsync(
      operation: () => repository.fetchData(),
      onSuccess: (data) => AppSnackbar.showSuccess('Loaded!'),
      onError: (error) => AppSnackbar.showError(error.message),
    );
  }
}
```

### Example View

```dart
class MyView extends GetView<MyViewModel> {
  @override
  Widget build(BuildContext context) {
    return Obx(() => controller.isLoading.value
        ? AppLoadingIndicator()
        : MyContent(),
    );
  }
}
```

## Demo Credentials

- **Email:** test@example.com
- **Password:** password123

## Dependencies

| Package | Purpose |
|---------|---------|
| get     | State management, DI, routing |
| intl    | Date/number formatting |

---

## MVVM Architecture: Pros and Cons

### ✅ Pros of MVVM

| Advantage | Description |
|-----------|-------------|
| **Separation of Concerns** | Clear boundaries between UI (View), logic (ViewModel), and data (Model) |
| **Testability** | ViewModels can be unit tested without UI dependencies |
| **Reactive UI** | Data binding ensures UI automatically updates when state changes |
| **Reusability** | ViewModels can be reused across different Views |
| **Maintainability** | Changes in one layer don't affect others significantly |
| **Parallel Development** | UI and business logic can be developed independently |
| **Scalability** | Easy to add new features without breaking existing code |
| **Debugging** | Easier to trace bugs due to clear layer separation |

### ❌ Cons of MVVM

| Disadvantage | Description | Impact |
|--------------|-------------|--------|
| **Boilerplate Code** | Requires creating ViewModel, Binding, and View for each feature | Increases development time for small features |
| **Complexity Overhead** | Simple features become over-engineered | Not ideal for small apps or prototypes |
| **Learning Curve** | Developers need to understand reactive programming and data binding | Slower onboarding for new team members |
| **ViewModel Bloat** | ViewModels can become fat with too many responsibilities | Hard to maintain large ViewModels |
| **Memory Consumption** | Reactive streams and observers consume more memory | Performance issues on low-end devices |
| **Tight Coupling Risk** | Views can become tightly coupled to specific ViewModels | Reduces flexibility |
| **No Domain Layer** | Business logic mixed in ViewModel | Difficult to share logic across features |
| **Testing Limitations** | Integration testing between layers can be challenging | Complex mocking required |
| **Navigation Logic** | ViewModel handling navigation can violate separation | Unclear responsibility |
| **State Management Complexity** | Complex state synchronization across multiple ViewModels | Hard to debug state issues |

---

## Alternative Architectures That Address MVVM Cons

### 1. 🏛️ Clean Architecture

**Best for:** Large-scale enterprise applications

**How it solves MVVM cons:**

| MVVM Con | Clean Architecture Solution |
|----------|----------------------------|
| ViewModel Bloat | Introduces **Use Cases** layer for business logic |
| No Domain Layer | Explicit **Domain Layer** with entities and use cases |
| Tight Coupling | Dependency Rule ensures outer layers depend on inner layers |
| Testing Limitations | Each layer is independently testable |

```
┌─────────────────────────────────────────────┐
│                 Presentation                │  ← Views, ViewModels
├─────────────────────────────────────────────┤
│                   Domain                    │  ← Use Cases, Entities
├─────────────────────────────────────────────┤
│                    Data                     │  ← Repositories, Sources
└─────────────────────────────────────────────┘
```

**Trade-off:** Even more boilerplate than MVVM

---

### 2. 🔷 BLoC (Business Logic Component)

**Best for:** Complex state management with event-driven architecture

**How it solves MVVM cons:**

| MVVM Con | BLoC Solution |
|----------|---------------|
| State Management Complexity | Unidirectional data flow (Event → BLoC → State) |
| Debugging | Clear event/state trail for debugging |
| Testing | Events and states are easily testable |
| ViewModel Bloat | BLoCs focus on single responsibility |

```
┌─────────┐    Event    ┌─────────┐    State    ┌─────────┐
│  View   │ ─────────▶ │   BLoC  │ ─────────▶ │  View   │
└─────────┘            └─────────┘            └─────────┘
```

**Trade-off:** Steeper learning curve, more verbose than MVVM

---

### 3. 🎯 MVI (Model-View-Intent)

**Best for:** Predictable state management with immutable states

**How it solves MVVM cons:**

| MVVM Con | MVI Solution |
|----------|--------------|
| State Management Complexity | Single immutable state object |
| Debugging | Time-travel debugging possible |
| Memory Issues | Immutable states are more memory efficient |
| Tight Coupling | Intent-based communication reduces coupling |

```
┌─────────┐   Intent   ┌─────────┐   Model   ┌─────────┐
│  View   │ ─────────▶ │ Intent  │ ────────▶ │  Model  │
└─────────┘            │ Handler │           └────┬────┘
     ▲                 └─────────┘                │
     │                                            │
     └────────────────── State ◀──────────────────┘
```

**Trade-off:** More complex setup, requires understanding of reducers

---

### 4. 🔄 Redux / Riverpod

**Best for:** Global state management with predictable updates

**How it solves MVVM cons:**

| MVVM Con | Redux/Riverpod Solution |
|----------|-------------------------|
| State Synchronization | Single source of truth (Store) |
| Debugging | DevTools for state inspection |
| Memory Consumption | Efficient state updates with selectors |
| ViewModel Bloat | Actions and reducers separate concerns |

**Trade-off:** Global state can become complex, action explosion

---

### 5. 🧱 Modular Architecture

**Best for:** Very large apps with multiple teams

**How it solves MVVM cons:**

| MVVM Con | Modular Solution |
|----------|------------------|
| Scalability | Independent modules with clear boundaries |
| Boilerplate | Shared core module reduces duplication |
| Team Collaboration | Teams own specific modules |
| Build Time | Modules can be built/tested independently |

```
┌─────────────────────────────────────────────────────┐
│                      App Shell                       │
├─────────────┬─────────────┬─────────────┬───────────┤
│   Auth      │   Home      │   Profile   │   Chat    │
│   Module    │   Module    │   Module    │   Module  │
├─────────────┴─────────────┴─────────────┴───────────┤
│                    Core Module                       │
│         (shared widgets, utils, themes)              │
└─────────────────────────────────────────────────────┘
```

**Trade-off:** Complex dependency management, module communication overhead

---

## Architecture Comparison Matrix

| Criteria | MVVM | Clean | BLoC | MVI | Redux |
|----------|:----:|:-----:|:----:|:---:|:-----:|
| **Learning Curve** | Medium | High | High | High | Medium |
| **Boilerplate** | Medium | Very High | High | High | Medium |
| **Testability** | Good | Excellent | Excellent | Excellent | Good |
| **Scalability** | Good | Excellent | Good | Good | Good |
| **State Management** | Good | Good | Excellent | Excellent | Excellent |
| **Small Apps** | ✅ | ❌ | ⚠️ | ❌ | ⚠️ |
| **Large Apps** | ⚠️ | ✅ | ✅ | ✅ | ✅ |
| **Team Size** | Small-Medium | Large | Medium-Large | Medium | Medium-Large |
| **Flutter Support** | Excellent | Good | Excellent | Good | Good |

---

## When to Use What?

| Scenario | Recommended Architecture |
|----------|--------------------------|
| Small app / MVP / Prototype | **MVC** or simple **MVVM** |
| Medium app with moderate complexity | **MVVM** (this template) |
| Large app with complex business logic | **Clean Architecture** |
| App with complex state flows | **BLoC** or **MVI** |
| App requiring global state | **Redux** or **Riverpod** |
| Multi-team large scale app | **Modular Architecture** |
| Real-time apps (chat, trading) | **BLoC** with streams |

---

## Hybrid Approach: MVVM + Clean Architecture

For the best of both worlds, you can combine MVVM with Clean Architecture:

```
lib/
├── core/                    # Shared utilities
├── features/
│   └── feature_name/
│       ├── data/            # Repositories, Sources, Models
│       ├── domain/          # Use Cases, Entities       ← NEW!
│       └── presentation/    # View, ViewModel, Binding
└── shared/                  # Shared widgets, styles
```

This approach:
- Keeps MVVM's reactive UI benefits
- Adds Clean Architecture's domain layer
- Solves ViewModel bloat with Use Cases
- Maintains feature-based modularization

---

## License

MIT License

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
