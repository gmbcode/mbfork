# 📱 Moonbase (Simplified Fork)

> Simplified Flutter app template with authentication and Firebase backend. This is a modified version with RevenueCat removed and a blank dashboard.

## Features

- 🔐 Authentication (Email, Google, Apple Sign-In)
- 👤 User profiles
- ⚙️ Settings (account deletion, blocked users management)
- 🔥 Firebase backend
- 🏗️ Clean architecture with BLoC pattern

## What's Different from Original

This fork has been simplified:
- ❌ **RevenueCat removed** - No subscription/monetization features
- ❌ **Posts & Comments removed** - Shows a blank welcome dashboard instead
- ✅ **Simplified setup** - Just needs your Firebase configuration

## Quick Start

### 1. Clone and Install

```bash
git clone https://github.com/gmbcode/mbfork.git
cd mbfork
flutter pub get
```

### 2. Setup Firebase

**You must provide your own `firebase_options.dart` file.**

See **[SETUP.md](SETUP.md)** for detailed Firebase setup instructions.

#### Quick Setup with FlutterFire CLI:

```bash
# Install FlutterFire CLI
dart pub global activate flutterfire_cli

# Configure Firebase (generates firebase_options.dart automatically)
flutterfire configure
```

### 3. Enable Authentication in Firebase Console

1. Go to [Firebase Console](https://console.firebase.google.com)
2. Select your project
3. Navigate to **Authentication** > **Sign-in method**
4. Enable:
   - Email/Password
   - Google (optional)
   - Apple (optional)

### 4. Create Firestore Database

1. In Firebase Console, go to **Firestore Database**
2. Click **Create database**
3. Start in **test mode**
4. Choose a location

### 5. Run the App

```bash
flutter run
```

## Project Structure

```
lib/
├── main.dart                    # App entry point
├── firebase_options.dart        # Your Firebase config (you provide this)
├── components/                  # Reusable UI components
├── features/
│   ├── auth/                   # Authentication
│   ├── home/                   # Home page (blank dashboard)
│   ├── moderation/             # User blocking
│   ├── profile/                # User profiles
│   └── settings/               # App settings
└── themes/                     # Light/Dark themes
```

## Documentation

- **[SETUP.md](SETUP.md)** - Detailed setup instructions
- **[Firebase Documentation](https://firebase.google.com/docs)**
- **[Flutter Documentation](https://docs.flutter.dev)**

## Features Removed from Original

The following features have been removed to simplify the app:
- RevenueCat integration
- Subscription/monetization features
- Posts and comments functionality
- Welcome page (Firebase is now required)

## License

MIT License - see [LICENSE](LICENSE) file

---

**Original template by** [Mitch Koko](https://youtube.com/mitchkoko)  
**Modified fork by** gmbcode
