# KindSpark: Volunteer Event Management App

KindSpark is a mobile app that helps organisers manage volunteer events in one place, replacing paper sheets, spreadsheets and chat groups. Organisers create events and track sign-ups and volunteers register for events, complete training and receive digital certificates.

Flutter and Firebase project, team of 2 | Jun to Aug 2026

## Features

**Organisers**
- Create events
- View their event list
- Track the number of volunteers registered for each event

**Volunteers**
- Register for events
- Complete training modules
- Receive digital certificates

## Screens
Role selection, login and sign up, volunteer home, organiser home, registration monitoring, training modules and profile.

## Built With
- Flutter and Dart (mobile app)
- Firebase (login and database)

## Team
- **Phoo Myat Nay Chi:** built the training modules, volunteer registration and event creation
- **Alinkar Phyo:** built the digital certificate feature
- **Together:** built the login and sign up and the database

## How to run
This repository does not include the Firebase configuration files, so you need to connect your own Firebase project:
1. Install Flutter.
2. Create a Firebase project and add the app then, generate `lib/firebase_options.dart` (for example with `flutterfire configure`) and add `android/app/google-services.json`.
3. Run `flutter pub get` then, `flutter run`.
