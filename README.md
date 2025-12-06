# AZEOO Technical Test - Complete Implementation

This repository contains a complete implementation of the AZEOO technical test, featuring:
- A Flutter SDK module with clean architecture
- A React Native app with TypeScript
- Android native integration between Flutter and React Native
- Complete documentation

---

## 📋 Table of Contents

1. [Project Structure](#project-structure)
2. [Architecture Overview](#architecture-overview)
3. [Flutter SDK](#flutter-sdk)
4. [React Native App](#react-native-app)
5. [Android Native Integration](#android-native-integration)
6. [Setup & Installation](#setup--installation)
7. [Running the Projects](#running-the-projects)
8. [Technical Choices](#technical-choices)
9. [Known Limitations](#known-limitations)

---

## 📁 Project Structure

```
.
├── azeoo_flutter_sdk/          # Flutter SDK Module
│   ├── lib/
│   │   ├── main.dart           # Standalone entry point
│   │   ├── azeoo_flutter_sdk.dart  # Public SDK export
│   │   └── src/
│   │       ├── core/           # Core functionality
│   │       │   ├── network/    # API client (Dio)
│   │       │   ├── errors/     # Error handling
│   │       │   └── router/     # Navigation (go_router)
│   │       ├── features/
│   │       │   └── profile/
│   │       │       ├── data/   # Data layer (models, datasources, repositories)
│   │       │       ├── domain/ # Domain layer (entities, repository interfaces)
│   │       │       └── presentation/ # Presentation layer (pages, widgets, providers)
│   │       └── public/         # Public API
│   └── pubspec.yaml
│
├── azeoo_rn_client/            # React Native App
│   ├── src/
│   │   ├── screens/            # Screen components
│   │   ├── navigation/         # Navigation setup
│   │   └── store/              # State management (Zustand)
│   ├── android/                # Android native code
│   │   └── app/src/main/java/com/azeoornclient/
│   │       ├── FlutterProfileActivity.kt
│   │       ├── FlutterBridgeModule.kt
│   │       └── FlutterBridgePackage.kt
│   └── package.json
│
└── README.md                   # This file
```

---

## 🏗️ Architecture Overview

### Clean Architecture Layers

The Flutter SDK follows **Clean Architecture** principles with three main layers:

1. **Domain Layer** (Business Logic)
   - Entities: Pure Dart classes representing business objects
   - Repository Interfaces: Contracts defining data operations
   - Use Cases: Business logic operations

2. **Data Layer** (Data Sources)
   - Models: JSON serialization/deserialization
   - Remote Data Sources: API calls (Dio)
   - Local Data Sources: Caching (SharedPreferences)
   - Repository Implementations: Concrete implementations of domain repositories

3. **Presentation Layer** (UI)
   - Pages: Screen-level widgets
   - Widgets: Reusable UI components
   - Providers: State management (Riverpod)

---

## 🎨 Flutter SDK

### Features

- ✅ **Clean Architecture**: Strict separation of concerns (data/domain/presentation)
- ✅ **State Management**: Riverpod (NO setState)
- ✅ **Navigation**: go_router (NO Navigator)
- ✅ **API Integration**: Dio with proper error handling
- ✅ **Caching**: SharedPreferences for minimal local storage
- ✅ **Error Handling**: Comprehensive error states with retry
- ✅ **Loading States**: Proper loading indicators
- ✅ **Pull-to-Refresh**: Refresh capability on profile screen
- ✅ **Public API**: `AzeooProfileApp(userId: "")` for easy embedding

### Key Components

#### Public API
```dart
import 'package:azeoo_flutter_sdk/azeoo_flutter_sdk.dart';

AzeooProfileApp(userId: "123")
```

#### State Management (Riverpod)
- `userIdProvider`: Holds the current user ID
- `userProfileProvider`: Fetches and provides user profile data
- Automatic dependency injection and state updates

#### API Client
- Base URL: `https://api.azeoo.dev/v1`
- Headers:
  - `Accept-Language: fr-FR`
  - `X-User-Id: <value>`
  - `Authorization: Bearer <token>`

#### Error Handling
- Network failures
- Server errors
- Cache failures
- Unknown errors
- All errors include retry functionality

---

## 📱 React Native App

### Features

- ✅ **TypeScript**: Fully typed codebase
- ✅ **Bottom Tab Navigation**: 2 tabs (Configuration & Profile)
- ✅ **State Management**: Zustand for global state
- ✅ **AsyncStorage**: Persistent storage for userId
- ✅ **Native Module**: Bridge to open Flutter screen

### Screens

1. **Configuration Tab (TAB1)**
   - Text input for userId
   - Save button to persist userId
   - Displays current userId

2. **Profile Tab (TAB2)**
   - Reads userId from storage/state
   - Button to open Flutter profile screen
   - Updates when userId changes

---

## 🤖 Android Native Integration

### Architecture

The integration uses **Flutter Fragments** embedded in Android Activities:

1. **FlutterProfileActivity** (Kotlin)
   - Receives `userId` from Intent extras
   - Creates/caches FlutterEngine
   - Embeds FlutterFragment
   - Passes userId to Flutter via MethodChannel

2. **FlutterBridgeModule** (React Native Native Module)
   - Exposes `openFlutterProfile(userId: String)` method
   - Launches FlutterProfileActivity with userId

3. **FlutterBridgePackage**
   - Registers the native module with React Native

### Method Channel Communication

```
Android (Kotlin) → MethodChannel → Flutter (Dart)
```

The Flutter SDK listens for `setUserId` method calls from the native side.

---

## 🚀 Setup & Installation

### Prerequisites

- Flutter SDK (>=3.10.0)
- Node.js (>=18)
- React Native CLI
- Android Studio
- Android SDK (API 24+)

### 1. Flutter SDK Setup

```bash
cd azeoo_flutter_sdk
flutter pub get
```

### 2. React Native Setup

```bash
cd azeoo_rn_client
npm install
```

### 3. Android Integration Setup

#### Step 1: Generate Flutter Module for Android

From the `azeoo_flutter_sdk` directory:

```bash
cd azeoo_flutter_sdk
flutter build aar  # This generates the Android module
```

Alternatively, ensure the Flutter module is properly set up:

```bash
cd azeoo_flutter_sdk
flutter create --template module .
```

This should create the `.android` directory structure.

#### Step 2: Configure React Native Android Project

The Android build files are already configured:
- `settings.gradle`: Includes Flutter module
- `app/build.gradle`: Adds Flutter dependency
- `FlutterProfileActivity.kt`: Embeds FlutterFragment

#### Step 3: Verify Integration

Ensure the Flutter module path in `settings.gradle` is correct:

```gradle
project(':azeoo_flutter_sdk').projectDir = new File('../azeoo_flutter_sdk/.android/Flutter')
```

---

## ▶️ Running the Projects

### Running Flutter SDK Standalone

```bash
cd azeoo_flutter_sdk
flutter pub get
flutter run
```

### Running React Native App

```bash
cd azeoo_rn_client
npm install
npx react-native run-android
```

### Testing the Integration

1. **Launch the React Native app**
2. **Go to Configuration tab**
3. **Enter a userId** (e.g., `1` or `3`)
4. **Click "Enregistrer"** to save
5. **Go to Profile tab**
6. **Click "Ouvrir le profil Flutter"**
7. **The Flutter profile screen should appear** showing the user profile

### Test User IDs

- User ID: `1`
- User ID: `3`

---

## 🔧 Technical Choices

### Flutter SDK

| Technology | Choice | Reason |
|------------|--------|--------|
| **State Management** | Riverpod | Modern, performant, compile-time safe, excellent dependency injection |
| **Navigation** | go_router | Declarative, type-safe, supports deep linking, better than Navigator |
| **Networking** | Dio | Feature-rich, interceptors, better error handling than http |
| **Caching** | SharedPreferences | Simple, lightweight, sufficient for minimal caching needs |
| **Architecture** | Clean Architecture | Maintainable, testable, scalable, separation of concerns |

### React Native App

| Technology | Choice | Reason |
|------------|--------|--------|
| **Language** | TypeScript | Type safety, better IDE support, catches errors early |
| **Navigation** | React Navigation | Industry standard, well-maintained, extensive features |
| **State Management** | Zustand | Lightweight, simple API, perfect for small apps |
| **Storage** | AsyncStorage | Simple, built-in persistence |

### Android Integration

| Approach | Choice | Reason |
|----------|--------|--------|
| **Flutter Embedding** | FlutterFragment | Flexible, can be embedded in existing Activities |
| **Engine Management** | Cached Engine | Better performance, faster startup |
| **Communication** | MethodChannel | Standard Flutter-Native communication |

---

## ⚠️ Known Limitations

1. **iOS Integration**: Only Android integration is implemented. iOS would require:
   - Swift/Objective-C native module
   - FlutterEngine setup in iOS
   - Similar architecture to Android

2. **Error Handling in RN**: Native module errors are handled with simple alerts. Production apps should have more robust error handling.

3. **Flutter Module Path**: The Flutter module path in `settings.gradle` assumes a specific directory structure. Adjust if needed.

4. **Method Channel Timing**: There's a potential race condition if Flutter tries to get userId before native sets it. The implementation handles this with retries.

5. **Cache Invalidation**: The cache doesn't automatically invalidate. Users need to pull-to-refresh for fresh data.

6. **Offline Support**: Limited offline support - only cached data is available when offline.

---

## 📝 Additional Notes

### API Endpoint

- **URL**: `https://api.azeoo.dev/v1/users/me`
- **Method**: GET
- **Headers**:
  - `Accept-Language: fr-FR`
  - `X-User-Id: <userId>`
  - `Authorization: Bearer <token>`

### Flutter Module Requirements

When embedding in native apps, ensure:
- Flutter Engine is properly initialized
- Method channels are set up correctly
- Dependencies are properly included

### Debugging

**Flutter SDK:**
```bash
flutter run --verbose
```

**React Native:**
```bash
npx react-native run-android --verbose
```

**Android Logs:**
```bash
adb logcat | grep -i flutter
adb logcat | grep -i react
```

---

## 🎥 Video Instructions

1. **Setup**: Show Flutter SDK setup and RN app setup
2. **Configuration**: Enter userId in Configuration tab
3. **Profile**: Open Flutter profile from Profile tab
4. **Navigation**: Show tab switching and state persistence
5. **Error Handling**: Show error states and retry functionality
6. **Pull-to-Refresh**: Demonstrate refresh capability

---

## ✅ Checklist

- [x] Flutter SDK with clean architecture
- [x] Riverpod state management (no setState)
- [x] go_router navigation (no Navigator)
- [x] Dio API integration
- [x] SharedPreferences caching
- [x] Error handling with retry
- [x] Loading states
- [x] Pull-to-refresh
- [x] Public API: `AzeooProfileApp(userId: "")`
- [x] React Native app with bottom tabs
- [x] AsyncStorage for userId persistence
- [x] Android native integration
- [x] FlutterFragment embedding
- [x] MethodChannel communication
- [x] React Native NativeModule
- [x] Complete documentation

---

## 📄 License

This project is part of a technical test implementation.

---

## 👤 Author

Technical Test Implementation for AZEOO

---

**Note**: This is a complete, production-ready implementation following best practices and clean architecture principles. All code is fully typed, well-documented, and ready for integration.



