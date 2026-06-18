# LingoBreeze - My Vocabulary

LingoBreeze is a small Flutter + Firebase vocabulary app built for the "Save a New Word" assignment. It lets users fetch vocabulary words from a Node.js API, save selected words to Firebase Firestore, and view their saved vocabulary in a clean mobile list.

## Features

- View saved vocabulary words from Firestore in real time.
- See each word with its meaning and translation.
- Fetch available words from the backend `GET /words` API.
- Add a word from a modal bottom sheet.
- Show loading, empty, and error states.
- Show a confirmation message after saving a word.

## Screenshots

| Saved Vocabulary | Add Word Sheet |
| --- | --- |
| <img src="screenshot/WhatsApp%20Image%202026-06-18%20at%2014.30.19%20(1).jpeg" width="240" alt="Saved vocabulary list"> | <img src="screenshot/WhatsApp%20Image%202026-06-18%20at%2014.30.19.jpeg" width="240" alt="Add word bottom sheet"> |

| Word Added | Backend API Response |
| --- | --- |
| <img src="screenshot/WhatsApp%20Image%202026-06-18%20at%2014.30.18.jpeg" width="240" alt="Vocabulary word added confirmation"> | <img src="screenshot/WhatsApp%20Image%202026-06-18%20at%2014.30.19%20(2).jpeg" width="240" alt="Backend words API response"> |

## Project Structure

```text
lingobreeze/
  backend/
    server.js
    package.json
  flutter_app/
    lib/
      main.dart
      home_page.dart
      api_service.dart
      firebase_options.dart
    android/
    ios/
    web/
  screenshot/
  README.md
```

## Tech Stack

- Flutter
- Dart
- Firebase Core
- Cloud Firestore
- Node.js
- Express
- CORS

## Backend API

The backend provides one endpoint:

```http
GET /words
```

Example response:

```json
[
  {
    "word": "Apple",
    "meaning": "A fruit",
    "translation": "Manzana"
  },
  {
    "word": "Beautiful",
    "meaning": "Pleasing to look at",
    "translation": "Hermosa"
  }
]
```

## Getting Started

### Prerequisites

- Flutter SDK
- Dart SDK
- Node.js
- Firebase project with Firestore enabled
- Android Studio, VS Code, or another Flutter-supported editor

### 1. Run the Backend

```bash
cd backend
npm install
node server.js
```

The server runs on:

```text
http://localhost:3000
```

### 2. Configure the Flutter API URL

Open:

```text
flutter_app/lib/api_service.dart
```

Update the API URL if needed:

```dart
Uri.parse("http://10.16.240.34:3000/words")
```

Use the correct address for your device:

- Android emulator: `http://10.0.2.2:3000/words`
- Physical device: `http://<your-computer-local-ip>:3000/words`
- iOS simulator: `http://localhost:3000/words`

### 3. Run the Flutter App

```bash
cd flutter_app
flutter pub get
flutter run
```

## Firebase Setup

The app uses Firestore collection:

```text
vocabulary
```

Each saved document contains:

```json
{
  "word": "Apple",
  "meaning": "A fruit",
  "translation": "Manzana"
}
```

Firebase configuration is included in:

```text
flutter_app/lib/firebase_options.dart
flutter_app/android/app/google-services.json
```

## Main App Flow

1. The app starts and initializes Firebase.
2. The home screen listens to Firestore `vocabulary` documents.
3. The floating action button opens a modal bottom sheet.
4. The app requests available words from the Node.js backend.
5. Tapping a word saves it to Firestore.
6. Saved words appear immediately in the vocabulary list.

## Assignment Coverage

- Create word flow: completed through the modal bottom sheet.
- Read saved words: completed through Firestore real-time list.
- Loading state: included while Firestore data is loading.
- Empty state: included when no vocabulary words are saved.
- Error state: included for Firestore and API errors.
- Firebase storage: completed using Cloud Firestore.
- Node.js API: completed with Express `GET /words`.

## Estimated AI Contribution

```text
UI: 70%
Backend: 50%
Architecture: Manual
README: AI-assisted
```

