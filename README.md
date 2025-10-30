# Pharmacy Assistant Pro

AI-powered mobile application for pharmacy professionals: licensed pharmacists, technicians, and students. Features include AI chat assistance, drug information lookup, practice exams, insurance rejection guidance, pharmacy law reference, and patient counseling helpers.

## 🚀 Quick Start

```bash
# Install Flutter deps
flutter pub get

# Run on a connected device or simulator
flutter run
```

## 🎯 Key Features

- ✅ **AI Chat Assistant** (OpenAI-powered)
- ✅ **Drug Information Lookup**
- ✅ **Practice Exams**
- ✅ **Insurance Rejection Helper**
- ✅ **Pharmacy Law Reference**
- ✅ **User Authentication** (Supabase)
- ✅ **Offline Support** (Hive caching)
- ✅ **Clean Architecture**

## 🏗️ Tech Stack

- Flutter, Dart
- Supabase (Auth, DB, Storage)
- OpenAI API
- Provider, GoRouter, GetIt/Injectable
- Hive, Shared Preferences, Secure Storage
- Dio/HTTP, Connectivity Plus

## 🔧 Local Setup

1) Prereqs
- Install Flutter SDK and set up an emulator/device
- Ensure Xcode (iOS) and/or Android Studio (Android) are installed

2) Clone and install
```bash
git clone <this-repo>
cd pharmacy_ai_assistant
flutter pub get
```

3) Environment variables
Create a `.env` file at the repository root. Example:
```
OPENAI_API_KEY=sk-xxxx
SUPABASE_URL=https://your-project.supabase.co
SUPABASE_ANON_KEY=your-anon-key
```

4) Run
```bash
flutter run
```

## ▶️ Useful Commands

```bash
# Generate code (freezed/json/hive) when models change
dart run build_runner build --delete-conflicting-outputs

# Run tests
flutter test

# Analyze and format
flutter analyze
dart format .
```

## 📂 Project Structure (high-level)

- `lib/`
  - `core/` shared utilities, router, theme, errors
  - `data/` data sources, repositories, models
  - `domain/` entities and use-cases
  - `presentation/` UI screens, widgets, state
- `assets/` images, fonts, animations, config
- `.env` environment variables (loaded via `flutter_dotenv`)

## 🔒 Secrets and Safety

- Do not commit `.env` or keys to version control
- Use organization-level secrets in CI/CD where applicable

## 🧪 Testing

```bash
flutter test
```

## 📱 Platform Notes

- iOS: open `ios/Runner.xcworkspace` in Xcode if you need native setup
- Android: ensure correct min/target SDK in `android/app/build.gradle`

## ❓ Troubleshooting

- Stuck fetching packages: `flutter pub cache repair`
- iOS codesign issues: ensure correct Team and bundle id in Xcode
- Android build fails on Kotlin/Gradle: update Android Studio and Gradle
- `.env` not loading: confirm it’s listed under `flutter/assets` in `pubspec.yaml`

---

Built with ❤️ for Pharmacy Professionals
