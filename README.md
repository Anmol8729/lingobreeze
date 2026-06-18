# LingoBreeze - My Vocabulary

LingoBreeze is a Flutter + Firebase vocabulary app built for the "Save a New Word" assignment. Users can fetch vocabulary words from a Node.js API, save selected words to Firebase Firestore, and view saved words in a clean mobile list.

## Screenshots

| Saved Vocabulary | Add Word Sheet |
| --- | --- |
| <img src="lingobreeze/screenshot/WhatsApp%20Image%202026-06-18%20at%2014.30.19%20(1).jpeg" width="240" alt="Saved vocabulary list"> | <img src="lingobreeze/screenshot/WhatsApp%20Image%202026-06-18%20at%2014.30.19.jpeg" width="240" alt="Add word bottom sheet"> |

| Word Added | Backend API Response |
| --- | --- |
| <img src="lingobreeze/screenshot/WhatsApp%20Image%202026-06-18%20at%2014.30.18.jpeg" width="240" alt="Vocabulary word added confirmation"> | <img src="lingobreeze/screenshot/WhatsApp%20Image%202026-06-18%20at%2014.30.19%20(2).jpeg" width="240" alt="Backend words API response"> |

## Features

- Fetch vocabulary words from a Node.js Express API.
- Save selected words to Firebase Cloud Firestore.
- Display saved vocabulary words in real time.
- Show word, meaning, and translation.
- Include loading, empty, and error states.
- Add words through a modal bottom sheet.

## Project Structure

```text
.
+-- lingobreeze/
|   +-- backend/
|   |   +-- server.js
|   |   +-- package.json
|   +-- flutter_app/
|   |   +-- lib/
|   |   |   +-- main.dart
|   |   |   +-- home_page.dart
|   |   |   +-- api_service.dart
|   |   |   +-- firebase_options.dart
|   |   +-- pubspec.yaml
|   +-- screenshot/
+-- package.json
+-- README.md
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

The backend exposes:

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

## How to Run

### 1. Start the Backend

```bash
cd lingobreeze/backend
npm install
node server.js
```

The backend runs on:

```text
http://localhost:3000
```

### 2. Configure the Flutter API URL

Open:

```text
lingobreeze/flutter_app/lib/api_service.dart
```

Update the URL if needed:

```dart
Uri.parse("http://10.16.240.34:3000/words")
```

Use the correct address for your device:

- Android emulator: `http://10.0.2.2:3000/words`
- Physical Android device: `http://<your-computer-local-ip>:3000/words`
- iOS simulator: `http://localhost:3000/words`

### 3. Run the Flutter App

```bash
cd lingobreeze/flutter_app
flutter pub get
flutter run
```

## Firebase

The app stores saved vocabulary in the Firestore collection:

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

Firebase configuration files are included in:

```text
lingobreeze/flutter_app/lib/firebase_options.dart
lingobreeze/flutter_app/android/app/google-services.json
```

## Assignment Coverage

- Create word flow: completed with modal bottom sheet.
- Read saved words: completed with Firestore real-time list.
- Loading state: included.
- Empty state: included.
- Error state: included.
- Firebase integration: completed using Cloud Firestore.
- Node.js API: completed using Express `GET /words`.

## Estimated AI Contribution

```text
UI: 70%
Backend: 50%
Architecture: Manual
README: AI-assisted
```
