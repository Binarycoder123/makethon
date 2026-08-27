# Skill Saathi

Skill Saathi is a Smart India Hackathon 2026 MVP for an AI-powered, multilingual, voice-first livelihood and skilling assistant for SC communities under PM-AJAY.

## Implemented

- Flutter Phase 1 foundation
- Feature-oriented folder structure
- Material 3 theme with centralized colors and typography
- GoRouter navigation
- Riverpod app state
- Splash, Welcome, Language Selection, and initial Conversation placeholder screens
- English, Hindi, and Tamil localization foundation
- Local language persistence with SharedPreferences
- Reusable starter widgets for buttons, language selection, chat, states, and cards
- Mock data architecture for the Phase 1 conversation preview
- Phase 2 local conversation experience
- Riverpod conversation state and mock conversation service
- Deterministic beneficiary profile extraction
- Quick replies, typing indicator, progress indicator, and profile review screen

## Planned

- Skill-gap analysis
- Training recommendations with demo data
- Livelihood opportunity screens
- Deterministic recommendation engine
- FastAPI backend
- MongoDB Atlas integration
- AI service abstraction and provider integration
- Speech-to-text and text-to-speech
- Offline and low-connectivity improvements

## Tech Stack

- Flutter, Dart, Material 3
- Riverpod
- GoRouter
- SharedPreferences for local language preference

Backend, MongoDB Atlas, and AI services are intentionally not implemented yet.

## Run

```bash
flutter pub get
flutter run
```

## Test

```bash
flutter analyze
flutter test
```

## Notes

No secrets, API keys, MongoDB credentials, or backend credentials should be stored in Flutter. Future sensitive integrations must go through the FastAPI backend.
