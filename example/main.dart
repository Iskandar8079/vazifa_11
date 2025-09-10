// example/main.dart
import 'package:dart_console_game/dart_console_game.dart';

Future<void> main() async {
  final game = GuessNumberGame(
    maxValues: [10, 50], 
    maxAttempts: 5,
  );

  await game.start(); 
}
