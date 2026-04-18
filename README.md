# a7_chat

a7_chat is a Flutter + Firebase real-time chat application with authentication, registration gating, and instant message streaming via Cloud Firestore.

---

## ✨ Highlights

- 🔐 **Authentication with Firebase Auth**
  - Email/password login
  - Email/password registration
- 🛂 **Registration/Login passcode gate**
  - Access is allowed only when a passcode exists in Firestore `allowed` collection
- 💬 **Realtime chat**
  - Firestore snapshot listener with newest messages first
- 🧠 **State management with `flutter_bloc`**
  - Dedicated Cubits for Login, Register, Chat, and input language direction
- 🌍 **Bi-directional message rendering**
  - Basic Arabic/English direction detection (`rtl`/`ltr`)
- 🎨 **Custom UI components**
  - Reusable chat bubbles, form fields, buttons, app bar, and auth screen sections

---

## 🧱 Tech Stack

- **Framework:** Flutter (Dart SDK `^3.7.0`)
- **Backend:** Firebase
  - Firebase Authentication
  - Cloud Firestore
- **State Management:** `flutter_bloc` (Cubit pattern)
- **UI Utility:** `modal_progress_hud_nsn`
- **Linting:** `flutter_lints`

---

## 🏗️ Architecture & Design

This project follows a lightweight layered approach:

- **Presentation Layer**
  - `lib/screens/*` for app pages
  - `lib/widgets/*` for reusable UI components
- **State Layer (Cubit/BLoC)**
  - `lib/screens/cubit/*` and `lib/widgets/cubits/*`
  - Handles async flow and emits UI states (`Loading`, `Success`, `Failure`, etc.)
- **Service Layer**
  - `lib/services/*` wraps Firebase Auth and access checks
- **Model Layer**
  - `lib/models/*` for app/domain data contracts
- **Helper Utilities**
  - `lib/helper/*` shared UI and mapping logic

### Patterns used

- **Cubit state machine** for auth and chat flows
- **Stateless widgets + composition** for UI reuse
- **Factory constructor parsing** for Firestore message models
- **Constants-driven configuration** (`lib/constants.dart`)

---

## 📂 Repository Structure

```text
lib/
├── main.dart
├── constants.dart
├── firebase_options.dart
├── models/
├── services/
├── helper/
├── screens/
│   ├── login_page.dart
│   ├── register_page.dart
│   ├── chat_page.dart
│   └── cubit/
└── widgets/
    ├── cubits/
    └── *.dart

assets/
├── images/
└── fonts/

android/ ios/ web/ macos/ windows/ linux/
```

---

## 🚀 Features Walkthrough

### 1) Authentication flow
- User opens **Login** page (`initialRoute`).
- `LoginCubit`:
  1. Checks passcode eligibility in Firestore `allowed`.
  2. Signs in via Firebase Auth.
  3. On success, triggers message stream and navigates to chat.

### 2) Registration flow
- `RegisterCubit`:
  1. Validates passcode against `allowed`.
  2. Creates account with Firebase Auth.
  3. Updates Firebase display name with username.

### 3) Realtime messaging
- `ChatCubit` listens to Firestore `messages` ordered by `createdAt` desc.
- Each message stores:
  - `text`
  - `id` (sender email)
  - `username`
  - `textDirection` (`En`/`Ar`)
  - `createdAt`

### 4) Message direction intelligence
- `TextCubit` detects Arabic script using regex and updates text direction.
- Chat bubbles render with matching text direction and alignment.

---

## 🛠️ Local Setup

### Prerequisites

- Flutter SDK installed and available in PATH
- Firebase project configured
- Platform-specific Firebase configuration files

### 1) Clone and install dependencies

```bash
git clone https://github.com/AhmadOsaMayad/chat-app.git
cd chat-app
flutter pub get
```

### 2) Create the missing vault file

`lib/firebase_options.dart` imports `package:a7_chat/app_vault.dart`, which is gitignored.  
Create `lib/app_vault.dart` with your API key constants:

```dart
const String kWebApiKey = '...';
const String kAndroidApiKey = '...';
const String kIosApiKey = '...';
const String kMacosApiKey = '...';
const String kWindowsApiKey = '...';
```

### 3) Configure Android Firebase key locally

Add this line to `android/local.properties` (or export it as env var `FIREBASE_ANDROID_API_KEY`):

```properties
firebase.android.apiKey=YOUR_ANDROID_FIREBASE_API_KEY
```

`android/app/google-services.json` is generated at build time from `android/app/google-services.template.json`.
If the key is missing, Android builds fail with a message asking you to set `FIREBASE_ANDROID_API_KEY` or `firebase.android.apiKey`.

### 4) Run the app

```bash
flutter run
```

---

## ✅ Quality Commands

```bash
flutter analyze
flutter test
```

---

## 🌐 Platform Notes

- Firebase options are configured for: **Android, iOS, macOS, Web, Windows**
- Linux Firebase options are not configured in `firebase_options.dart`

---

## 🔒 Firebase Data Expectations

### Collections used

- `allowed`
  - Document field: `passCode` (used as access gate)
- `messages`
  - `text`, `createdAt`, `id`, `username`, `textDirection`

---

## 🎨 Branding & Assets

- App name in UI: **a7_chat**
- Primary color theme: `#2B475E`
- Custom font: **Pacifico**
- Assets:
  - `assets/images/scholar0.png` (logo)
  - `assets/images/wp.jpg` (chat wallpaper)

---

## 🧭 Suggested Next Improvements

- Add robust unit/widget/integration tests for Cubits and auth/chat flows
- Improve input validation (email format, password constraints)
- Add user profile persistence in Firestore
- Add chat room / group-chat support
- Add offline caching and optimistic UI for messages
- Add CI pipeline for analyze/test/build

---

## 👤 Author

Developed in repository: `AhmadOsaMayad/chat-app`
