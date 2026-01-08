# MediApp

A Flutter application with Firebase Authentication integration.

## Features

- 🔐 User Authentication (Email/Password)
- 📱 Cross-platform support (iOS, Android, Web, Desktop)
- 🔥 Firebase Integration
  - Firebase Auth
  - Cloud Firestore

## Prerequisites

Before you begin, ensure you have the following installed:
- [Flutter SDK](https://flutter.dev/docs/get-started/install) (3.7.0 or higher)
- [Dart SDK](https://dart.dev/get-dart) (included with Flutter)
- [Firebase CLI](https://firebase.google.com/docs/cli) (for Firebase setup)
- An IDE (VS Code, Android Studio, or IntelliJ IDEA)

## Getting Started

### 1. Clone the repository

```bash
git clone https://github.com/yourusername/mediapp.git
cd mediapp
```

### 2. Install dependencies

```bash
flutter pub get
```

### 3. Firebase Setup

1. Create a new Firebase project at [Firebase Console](https://console.firebase.google.com/)
2. Enable Email/Password authentication in Firebase Console
3. Add your platform-specific Firebase configuration files:
   - **Android**: Download `google-services.json` and place it in `android/app/`
   - **iOS**: Download `GoogleService-Info.plist` and place it in `ios/Runner/`
   - **Web**: Add Firebase config to `web/index.html`

4. (Optional) Use FlutterFire CLI for automatic configuration:
```bash
dart pub global activate flutterfire_cli
flutterfire configure
```

### 4. Run the app

```bash
flutter run
```

## Project Structure

```
lib/
├── main.dart           # Entry point and authentication UI
```

## Dependencies

- `firebase_core: ^3.13.0` - Firebase Core SDK
- `firebase_auth: ^5.5.3` - Firebase Authentication
- `cloud_firestore: ^5.6.7` - Cloud Firestore database

## Building for Production

### Android
```bash
flutter build apk --release
```

### iOS
```bash
flutter build ios --release
```

### Web
```bash
flutter build web --release
```

## Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## Support

For issues and questions, please open an issue on GitHub.

## Acknowledgments

- Built with [Flutter](https://flutter.dev/)
- Powered by [Firebase](https://firebase.google.com/)
