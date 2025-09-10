library dart_console_game;

import 'dart:io';
import 'dart:math';

abstract class ConsoleGame {
  final String name;
  ConsoleGame(this.name);
  Future<void> start();
}

class GuessNumberGame extends ConsoleGame {
  final Random _random = Random();
  final List<int> maxValues;
  final int maxAttempts;

  GuessNumberGame({
    String name = 'Guess Number',
    this.maxValues = const [10, 50],
    this.maxAttempts = 5,
  }) : super(name);

  @override
  Future<void> start() async {
    _clearScreen();
    _printHeader();

    int level = 0;
    while (true) {
      final int maxValue = maxValues[level.clamp(0, maxValues.length - 1)];
      await _playLevel(level + 1, maxValue);

      if (level < maxValues.length - 1) {
        stdout.write('\nKeyingi levelga o‘tmoqchimisiz? (y/n): ');
        final next = stdin.readLineSync()?.trim().toLowerCase();
        if (next == 'y') {
          level++;
          _clearScreen();
          _printHeader();
          continue;
        }
      }

      stdout.write('\nYana o‘ynaysizmi? (y/n): ');
      final again = stdin.readLineSync()?.trim().toLowerCase();
      if (again == 'y') {
        level = 0;
        _clearScreen();
        _printHeader();
        continue;
      }

      stdout.writeln('\nRahmat! O‘yindan chiqildi.');
      break;
    }
  }

  Future<void> _playLevel(int levelNumber, int maxValue) async {
    final secret = _random.nextInt(maxValue) + 1;
    int attemptsLeft = maxAttempts;

    stdout.writeln('Level $levelNumber — Topiladigan son: 1..$maxValue');
    stdout.writeln('Sizda $attemptsLeft ta urinishingiz bor.');
    stdout.writeln('+-----------------------------+');
    stdout.writeln('|  X | O | _ — ASCII ko‘rinish  |');
    stdout.writeln('+-----------------------------+');

    while (attemptsLeft > 0) {
      stdout.write('\nTaxmin kiriting (q - chiqish): ');
      final line = stdin.readLineSync();
      if (line == null) continue;
      final trimmed = line.trim().toLowerCase();
      if (trimmed == 'q') {
        stdout.writeln('Leveldan chiqildi.');
        return;
      }

      final guess = int.tryParse(trimmed);
      if (guess == null) {
        stdout.writeln('Iltimos butun son kiriting.');
        continue;
      }

      if (guess == secret) {
        stdout.writeln('\n🎉 Tabriklaymiz! Topdingiz — $secret');
        stdout.writeln('  X | O | X');
        return;
      } else {
        attemptsLeft--;
        if (guess < secret) {
          stdout.writeln('⬆️  Ko‘proq qiymat (urinish qoldi: $attemptsLeft)');
        } else {
          stdout.writeln('⬇️  Kamroq qiymat (urinish qoldi: $attemptsLeft)');
        }
      }
    }

    stdout.writeln('\nAfsus, urinishingiz tugadi. To‘g‘ri javob: $secret');
  }

  void _printHeader() {
    stdout.writeln('===============================');
    stdout.writeln('   $name  (Console Mini Game)');
    stdout.writeln('===============================');
  }

  void _clearScreen() {
    if (Platform.isWindows) {
      stdout.write('\x1B[2J\x1B[0;0H');
    } else {
      stdout.write('\x1B[2J\x1B[3J\x1B[H');
    }
  }
}
