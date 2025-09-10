# dart_console_game 🎮

A simple console-based mini game package for Dart.

## Features
- Console game engine
- `GuessNumberGame` with multiple levels
- Retry option
- Minimal ASCII UI (X | O | _, ⬆️ ⬇️ ko‘rsatkichlar)

## Usage
```dart
import 'package:dart_console_game/dart_console_game.dart';

Future<void> main() async {
  final game = GuessNumberGame(
    maxValues: [10, 50], // Level 1: 1..10, Level 2: 1..50
    maxAttempts: 5,
  );

  await game.start();
}
