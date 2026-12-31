# Campus OS

[![CI](https://github.com/icarusiftctts/campusos/actions/workflows/ci.yml/badge.svg)](https://github.com/icarusiftctts/campusos/actions/workflows/ci.yml)

A hackathon prototype of one app for student life: lectures, attendance and daily essentials. I built it in a day, on 6 June 2026, with Flutter, Riverpod, Firebase and Gemini.

The most complete idea is **lecture to flashcards**. The app listens to a lecture, transcribes it with the phone's speech recognition, and asks Gemini to turn the transcript into ten question-and-answer cards.

## What works and what doesn't

| Feature | Status |
|---|---|
| Google sign-in with Firebase, profile saved to Firestore | Built |
| Live transcription of lectures | Built |
| Flashcard generation with Gemini, saved offline in Hive | Built |
| On-device generation with Gemma through a Kotlin platform channel | Written, not connected to the UI |
| Attendance dashboard from an uploaded PDF | Screens built, Gemini extraction not connected |
| "How many classes can I miss?" calculator | Logic written and tested, not connected to the UI |
| Flashcard review, document scanner | Interface only |
| Calendar, expenses, notifications, progress | Placeholder screens |

## Run it

You need Flutter, an Android device and a [Gemini API key](https://aistudio.google.com/apikey).

```bash
git clone https://github.com/icarusiftctts/campusos.git
cd campusos
flutter pub get
flutter run --dart-define=GEMINI_API_KEY=your_key
```

Google sign-in needs your own Firebase project. Run `flutterfire configure` to replace the bundled configuration.

A key passed this way still ends up inside the app, which is fine for a demo. A public release should call Gemini from a server.

## Project layout

```
lib/
├── core/       Router, theme, speech and AI services, shared widgets
├── features/   One folder per feature, split into data and presentation
└── shared/     Splash screen
android/        Includes the Gemma platform channel in MainActivity.kt
```

## Author

[Praneel Dev](https://github.com/icarusiftctts)
