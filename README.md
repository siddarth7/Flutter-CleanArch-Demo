# Farmer Onboarding App - Firebase, Provider, SharedPreferences

A beginner-friendly Flutter Firebase project where a farmer can:

1. Register with email and password
2. Login
3. Stay logged in after closing and reopening the app
4. Add farmer details
5. View saved farmer details
6. Edit and update farmer details

## Tech Stack

- Flutter
- Firebase Authentication
- Cloud Firestore
- Provider
- SharedPreferences
- Feature-first Clean Architecture

## Added SharedPreferences Flow

```txt
App opens
   ↓
SplashScreen checks SharedPreferences + Firebase currentUser
   ↓
If both are valid → FarmerFormScreen
   ↓
Otherwise → LoginScreen
```

## Folder Structure

```txt
lib/
 ├── main.dart
 ├── firebase_options.dart
 ├── core/
 │   ├── app_theme.dart
 │   ├── di/app_providers.dart
 │   └── errors/app_exception.dart
 └── features/
     ├── auth/
     │   ├── di/auth_injection.dart
     │   ├── data/
     │   │   ├── local/auth_local_storage.dart
     │   │   ├── models/auth_user_model.dart
     │   │   └── repositories/auth_repository_impl.dart
     │   ├── domain/
     │   │   ├── entities/auth_user_entity.dart
     │   │   ├── exceptions/auth_exception.dart
     │   │   ├── repositories/auth_repository.dart
     │   │   └── usecases/
     │   │       ├── get_current_user_usecase.dart
     │   │       ├── has_saved_login_session_usecase.dart
     │   │       ├── login_usecase.dart
     │   │       ├── logout_usecase.dart
     │   │       └── register_usecase.dart
     │   └── presentation/
     │       ├── screens/
     │       │   ├── login_screen.dart
     │       │   └── splash_screen.dart
     │       └── provider/auth_provider.dart
     └── farmer/
         ├── di/farmer_injection.dart
         ├── data/
         ├── domain/
         └── presentation/
```

## Firebase Setup

### 1. Create Firebase project

Create a Firebase project in Firebase Console.

### 2. Enable Email/Password Authentication

```txt
Authentication > Sign-in method > Email/Password > Enable
```

### 3. Enable Firestore

```txt
Firestore Database > Create database
```

### 4. Configure FlutterFire

From project root:

```bash
dart pub global activate flutterfire_cli
flutterfire configure
```

This replaces the placeholder:

```txt
lib/firebase_options.dart
```

## Install Dependencies

```bash
flutter pub get
```

## Run

```bash
flutter run
```

For Chrome:

```bash
flutter run -d chrome
```

## Firestore Structure

```txt
farmers
 └── USER_UID
      ├── name
      ├── phone
      ├── village
      └── cattleCount
```

## Firestore Rules for Testing

```js
rules_version = '2';

service cloud.firestore {
  match /databases/{database}/documents {
    match /farmers/{userId} {
      allow read, write: if request.auth != null
                         && request.auth.uid == userId;
    }
  }
}
```

## App Flow

### First Login

```txt
Register/Login
   ↓
SharedPreferences saves is_logged_in = true
   ↓
Farmer screen opens
```

### App Reopen

```txt
SplashScreen opens
   ↓
Checks SharedPreferences
   ↓
Checks FirebaseAuth.currentUser
   ↓
Navigates to Farmer screen if session is valid
```

### Logout

```txt
User taps logout
   ↓
Firebase signOut()
   ↓
SharedPreferences clears is_logged_in
   ↓
Login screen opens
```

## Why Both Firebase and SharedPreferences?

Because checking only SharedPreferences is unsafe.

A stale local flag may say user is logged in, but Firebase may not have a valid current user.

So the project checks both:

```dart
final hasLocalSession = await localStorage.isLoggedIn();
final hasFirebaseUser = firebaseAuth.currentUser != null;

return hasLocalSession && hasFirebaseUser;
```

This is safer and still beginner-friendly.

## Common Errors

### `DefaultFirebaseOptions.currentPlatform` is null

Run:

```bash
flutterfire configure
```

### `flutterfire` command not found

Run:

```bash
dart pub global activate flutterfire_cli
```

### Login not working

Enable Email/Password in Firebase Console.

### Firestore permission denied

Check Firestore security rules.

## Important Note About SharedPreferences

Firebase Authentication already persists the logged-in user on mobile and web.

This project uses SharedPreferences only as a simple local session flag:

```txt
is_logged_in = true / false
```

It does not store:

- password
- Firebase token
- sensitive user data

Do not store passwords in SharedPreferences.

## Production Improvements

Before production, add:

- email verification
- forgot password
- form validation
- secure rules
- offline handling
- encrypted storage for sensitive local data
- proper routing with go_router
