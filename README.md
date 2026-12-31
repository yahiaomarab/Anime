# Anime App

![Flutter](https://img.shields.io/badge/Flutter-02569B?style=flat-square&logo=flutter&logoColor=white) ![Dart](https://img.shields.io/badge/Dart-0175C2?style=flat-square&logo=dart&logoColor=white) ![BLoC](https://img.shields.io/badge/BLoC-13B9FD?style=flat-square&logo=bloc&logoColor=white)

A Flutter anime-browsing app that consumes a REST API with Dio and BLoC.

## Features

- API integration with Dio
- BLoC state management
- Bottom navigation with google_nav_bar

## Tech Stack

- Flutter · Dart · flutter_bloc
- Dio

## Getting Started

```bash
flutter pub get
flutter run
```

Checks:

```bash
flutter analyze
flutter test
```

## Status

Learning / archived project (2023) — API-handling practice. Modernised and verified 2026-12-31 on current Flutter: Dart SDK constraint raised to `>=3.0.0 <4.0.0`, dependencies bumped (flutter_bloc 9, dio 5), case-sensitive import paths and cubit naming fixed, `flutter analyze` reports 0 errors, the smoke test passes and the home screen was rendered and screenshot-verified locally. The 2023 quotes API it consumed appears unavailable, so the app now shows a clear loading/error state instead of a blank list.
---

**Author:** [Yahia Omar](https://github.com/yahiaomarab) — Flutter & Applied AI Engineer · [LinkedIn](https://www.linkedin.com/in/yahia-omar-019b70238/)
