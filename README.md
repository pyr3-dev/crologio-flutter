# crologio

A new Flutter project.

## Getting Started

### Setup

To clean dependencies, run:

```bash
flutter clean
```
To install dependencies, run:

```bash
flutter pub get
```

### Run

To run the project in debug mode, use:

```bash
flutter run
```

## Build Runner

To generate files using `build_runner`, use the following commands:

### One-time build
```bash
dart run build_runner build --delete-conflicting-outputs
```

### Watch mode
```bash
dart run build_runner watch --delete-conflicting-outputs
```

### Build for release
```bash
flutter build appbundle --release
```