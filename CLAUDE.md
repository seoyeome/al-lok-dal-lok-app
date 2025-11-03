# CLAUDE.md

This file provides guidance to Claude Code (claude.ai/code) when working with code in this repository.

## Project Overview

"알록달록 수학" (Colorful Math) is a Flutter-based educational mobile application for high school mathematics. The app provides interactive math problem-solving with support for multiple grade levels and subjects including Calculus, Geometry, Probability & Statistics, and various levels of Math courses.

**Tech Stack:**
- Flutter SDK: ^3.9.2
- Firebase Core: ^4.2.0
- Platform Support: Android, iOS, Web, macOS, Windows, Linux

## Development Commands

### Setup & Dependencies
```bash
flutter pub get                    # Install/update dependencies
flutter pub upgrade               # Upgrade dependencies to latest versions
flutter pub outdated              # Check for outdated packages
```

### Running the Application
```bash
flutter run                       # Run on connected device/emulator
flutter run -d chrome             # Run on Chrome (web)
flutter run -d macos              # Run on macOS desktop
flutter run -d android            # Run on Android device/emulator
flutter run -d ios                # Run on iOS device/simulator
```

### Building
```bash
flutter build apk                 # Build Android APK
flutter build appbundle           # Build Android App Bundle (for Play Store)
flutter build ios                 # Build for iOS
flutter build web                 # Build for web deployment
flutter build macos               # Build for macOS
flutter build windows             # Build for Windows
```

### Testing & Quality
```bash
flutter test                      # Run all unit/widget tests
flutter test test/widget_test.dart # Run specific test file
flutter analyze                   # Run static analysis (lint checks)
flutter doctor                    # Check Flutter installation and dependencies
```

### Cleaning
```bash
flutter clean                     # Remove build artifacts
flutter pub cache repair          # Repair package cache if corrupted
```

## Application Architecture

### Navigation Flow
The app follows a hierarchical navigation pattern:
```
HomeScreen (root)
  └─> SubjectSelectionScreen (grade-based)
       └─> ProblemListScreen (subject-based)
            └─> ProblemSolvingScreen (individual problems)
                 └─> ResultScreen (shows correctness & solution)
```

Additional screens accessible from HomeScreen:
- HistoryScreen: User's problem-solving history
- (Future: Chat, Games, Profile sections indicated by bottom nav)

### Screen Responsibilities

**HomeScreen** (`lib/screens/home_screen.dart`)
- Entry point with bottom navigation (5 tabs)
- "Today's Problem" featured card
- Subject filter chips (도형, 방정식, 함수, etc.)
- Search functionality placeholder
- Daily ranking display (leaderboard)
- Uses Material3 design with gradient backgrounds

**SubjectSelectionScreen** (`lib/screens/subject_selection_screen.dart`)
- Displays grade-specific math subjects in a 2-column grid
- Available subjects: 수학 I, 수학 II, 미적분, 기하, 확률과 통계, 수학(상)
- Each subject card has unique color gradient and icon
- Navigates to ProblemListScreen on tap

**ProblemListScreen** (`lib/screens/problem_list_screen.dart`)
- Shows list of problems for selected grade/subject
- Currently displays dummy data (problems 1-10)
- Filter chips for problem categories (난이도, 주제, 유형)
- Problems displayed as cards with color-coded difficulty

**ProblemSolvingScreen** (`lib/screens/problem_solving_screen.dart`)
- Displays problem statement with multiple-choice answers (5 options)
- Tracks selected answer via local state
- Submit button enabled only when answer selected
- Passes selected answer to ResultScreen on submission

**ResultScreen** (`lib/screens/result_screen.dart`)
- Shows correctness feedback (correct/incorrect)
- Displays full solution explanation
- Options to retry problem or navigate home
- Visual feedback with color-coded results

**HistoryScreen** (`lib/screens/history_screen.dart`)
- Shows user's past problem-solving attempts
- Displays grade, subject, problem details, and result
- Currently uses dummy data for demonstration

### Data Flow Notes
- **No state management library yet**: All state is local (StatefulWidget with setState)
- **No data models**: Currently using inline data structures (Maps, Lists)
- **No backend integration**: All data is hardcoded/dummy data
- **Firebase commented out**: Firebase initialization exists in main.dart but is commented out (lines 8-15)

### Design System
- **Theme**: Material3 with deep purple primary color (`Colors.deepPurple`)
- **Gradients**: Heavy use of gradient backgrounds (blue, purple shades)
- **Cards**: Rounded corners (12-24px radius), elevation shadows
- **Bottom Nav**: Uses `BottomAppBar` with `CircularNotchedRectangle` for FAB integration
- **Typography**: Bold headers (24-36px), standard body text (14-18px)

## Firebase Integration (Planned)

The app includes Firebase Core dependency and google-services.json configuration file in `android/app/`. Firebase initialization code exists in `lib/main.dart:4-15` but is currently commented out. When enabling Firebase:

1. Uncomment Firebase initialization in main.dart
2. Import required Firebase packages
3. Ensure platform-specific Firebase config files are present (google-services.json for Android, GoogleService-Info.plist for iOS)

## Code Conventions

- **File naming**: snake_case (e.g., `home_screen.dart`)
- **Widget organization**: Private widget builder methods prefixed with `_build` (e.g., `_buildTopBar()`)
- **Korean text**: UI displays Korean language strings directly in code
- **Lint rules**: Uses `package:flutter_lints/flutter.yaml` (default Flutter lints)
- **State pattern**: Stateful widgets with setState for UI updates

## Project Structure

```
lib/
  ├── main.dart                          # App entry point
  ├── models/                            # Data models (currently empty)
  └── screens/                           # UI screens
      ├── home_screen.dart
      ├── subject_selection_screen.dart
      ├── problem_list_screen.dart
      ├── problem_solving_screen.dart
      ├── result_screen.dart
      └── history_screen.dart
```

## Development Notes

- The app is in early development with dummy/placeholder data throughout
- Bottom navigation has 5 tabs but only home functionality is implemented
- Search bar on home screen is non-functional (placeholder UI)
- Models directory exists but contains no data model classes
- Consider implementing proper state management (Provider/Riverpod/Bloc) before backend integration
- Need to create actual data models in `lib/models/` for Problem, User, Result, etc.
