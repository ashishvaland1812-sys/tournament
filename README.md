# 🎮 Tournament — Flutter Esports App

A production-grade Flutter module for a competitive esports tournament platform, built with **Clean Architecture** and **Provider** state management.

---

## 📁 Project Structure

```
lib/
├── core/
│   ├── constants/         # AppConstants, AppTheme, AppColors, AppRoutes
│   ├── errors/            # Failure classes
│   └── utils/             # Validators
├── data/
│   ├── datasources/       # Remote & Local data sources
│   ├── models/            # Data models (extend domain entities)
│   └── repositories/      # Repository implementations
├── domain/
│   ├── entities/          # Pure domain entities (Equatable)
│   └── repositories/      # Abstract repository interfaces
├── presentation/
│   ├── providers/         # AuthProvider, TournamentProvider, LeaderboardProvider
│   ├── screens/
│   │   ├── auth/          # SplashScreen, LoginScreen
│   │   ├── tournament/    # TournamentListScreen
│   │   └── leaderboard/   # LeaderboardScreen
│   └── widgets/           # Reusable UI components
├── service_locator.dart   # Manual DI
└── main.dart
```

---

## 🚀 Setup

```bash
flutter pub get
flutter run
```

**Login Credentials** (from dummyjson.com):
- Username: `emilys`
- Password: `emilyspass`

---

## 🏗️ Architecture

### Clean Architecture Layers

| Layer        | Responsibility                          |
|-------------|------------------------------------------|
| Domain      | Entities, Repository interfaces          |
| Data        | API calls, local storage, implementations|
| Presentation| UI, Providers (state management)         |

### Dependency Flow
```
Presentation → Domain ← Data
```
Providers depend on repository interfaces. Implementations are injected via `ServiceLocator`.

---

## 🧩 Features

### ✅ Authentication
- Login via `https://dummyjson.com/auth/login`
- Token stored securely via `flutter_secure_storage`
- Route guard: auto-redirect on app launch
- Form validation (username required, password min 6 chars)
- Loading state & error feedback

### ✅ Tournament List
- Pull-to-refresh
- Wallet balance displayed
- Logged-in email shown
- Logout with confirmation dialog
- Custom shimmer loading (no package)

### ✅ Join Tournament Logic
| Condition               | Result                    |
|------------------------|---------------------------|
| Already joined         | "Already joined" message  |
| Slots = 0              | "Tournament Full" button  |
| Balance < Entry Fee    | "Insufficient Balance"    |
| All checks pass        | Fee deducted, slot reduced|

### ✅ Leaderboard
- 25 mock players
- Pagination (10 per page)
- Lazy loading on scroll
- Pull-to-refresh
- Podium view for top 3

---

## 🧪 Unit Tests

```bash
flutter test
```

Tests cover:
- Wallet balance guard (insufficient funds)
- Tournament full detection
- Slot decrement logic
- copyWith immutability
- Failure messages

---

## 📦 Dependencies

```yaml
provider: ^6.1.1          # State management
shared_preferences: ^2.2.2 # Wallet/joined storage
http: ^1.1.0               # API calls
flutter_secure_storage: ^9.0.0 # Token storage
equatable: ^2.0.5          # Model equality
```

---

## 🎨 Design
- Dark theme with cyan `#00E5FF` primary
- Gold gradient wallet chip
- Game-specific color coding on tournament cards
- Animated splash screen
- Slide + fade login animation
