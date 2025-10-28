# Moonbase Setup Instructions

This guide will help you set up the Moonbase app with your Firebase project.

## Prerequisites

- Flutter SDK installed
- Firebase account
- A Firebase project created at [Firebase Console](https://console.firebase.google.com)

## Setup Steps

### 1. Install Dependencies

```bash
flutter pub get
```

### 2. Configure Firebase

You need to replace the template `lib/firebase_options.dart` file with your actual Firebase configuration.

#### Option A: Using FlutterFire CLI (Recommended)

1. Install the FlutterFire CLI:
   ```bash
   dart pub global activate flutterfire_cli
   ```

2. Run the configuration command:
   ```bash
   flutterfire configure
   ```

3. Follow the prompts to:
   - Select your Firebase project
   - Choose the platforms you want to support (iOS, Android, Web, etc.)
   - The CLI will automatically generate the `lib/firebase_options.dart` file

#### Option B: Manual Configuration

If you already have a `firebase_options.dart` file from another project:

1. Replace `lib/firebase_options.dart` with your existing file
2. Make sure it includes the `DefaultFirebaseOptions` class with your Firebase configuration

### 3. Set Up Firebase Services

#### Authentication

1. In the [Firebase Console](https://console.firebase.google.com), go to your project
2. Navigate to **Authentication** > **Sign-in method**
3. Enable the following providers:
   - Email/Password
   - Google (optional)
   - Apple (optional, required for iOS App Store submission)

#### Firestore Database

1. In Firebase Console, go to **Firestore Database**
2. Click **Create database**
3. Start in **test mode** (you can configure security rules later)
4. Choose a location for your database

### 4. Platform-Specific Setup

#### iOS Setup

1. Open `ios/Runner.xcworkspace` in Xcode
2. Update the bundle identifier to match your Firebase iOS app
3. For Apple Sign-In (optional):
   - Enable "Sign in with Apple" capability in Xcode
   - Add the capability in your Apple Developer account

#### Android Setup

1. Download `google-services.json` from Firebase Console
2. Place it in `android/app/` directory
3. Update the package name in `android/app/build.gradle` to match your Firebase Android app

#### Web Setup (optional)

1. Firebase configuration is handled by `firebase_options.dart`
2. Make sure the web configuration is included

### 5. Run the App

```bash
flutter run
```

## What Changed from Original Template

The following changes have been made to simplify the app:

1. **RevenueCat Removed**: All subscription and monetization features have been removed
2. **Blank Dashboard**: After logging in, users see a simple welcome dashboard instead of posts
3. **Firebase Required**: The app now requires Firebase to be configured (no welcome page fallback)

## Features Available

- ✅ User authentication (Email, Google, Apple)
- ✅ User profiles
- ✅ Settings (account deletion, blocked users)
- ✅ Firebase backend
- ❌ Posts and comments (removed - blank dashboard instead)
- ❌ Subscriptions (removed)
- ❌ RevenueCat integration (removed)

## Customization

To customize the blank dashboard, edit `lib/features/home/presentation/pages/home_page.dart`.

## Troubleshooting

### "Firebase not initialized" error
- Make sure you've run `flutterfire configure` or manually added your `firebase_options.dart` file

### Authentication not working
- Check that you've enabled the authentication providers in Firebase Console
- Verify your Firebase configuration is correct

### Build errors
- Run `flutter clean` then `flutter pub get`
- Make sure all platform-specific setup is complete

## Support

For issues or questions, please refer to:
- [Flutter Documentation](https://docs.flutter.dev)
- [Firebase Documentation](https://firebase.google.com/docs)
- [FlutterFire Documentation](https://firebase.flutter.dev)
