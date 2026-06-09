import 'dart:io';
import 'dart:math' as math;

void main() {
  final calculator = Calculator();

  print('');
  print('╔══════════════════════════════════════╗');
  print('║          ✨ Dart Calculator ✨         ║');
  print('║     простой и рабочий калькулятор     ║');
  print('╚══════════════════════════════════════╝');
  print('');

  while (true) {
    try {
      stdout.write('Введите первое число: ');
      final a = double.parse(stdin.readLineSync() ?? '');

      stdout.write('Введите операцию (+, -, *, /, ^, %): ');
      final op = (stdin.readLineSync() ?? '').trim();

      stdout.write('Введите второе число: ');
      final b = double.parse(stdin.readLineSync() ?? '');

      final result = calculator.calculate(a, op, b);

      print('');
      print('╔══════════════════════════════════════╗');
      print(
        '║ Результат: ${result.toStringAsFixed(2).replaceAll(RegExp(r'\.00\b'), '')}      ║',
      );
      print('╚══════════════════════════════════════╝');
      print('');

      stdout.write('Посчитать ещё? (y/n): ');
      final answer = (stdin.readLineSync() ?? '').trim().toLowerCase();
      if (answer != 'y' && answer != 'д') {
        print('\nДо свидания!');
        break;
      }
      print('');
    } on FormatException catch (_) {
      stderr.writeln('Ошибка: введите корректные числа.');
      print('');
    } on ArgumentError catch (e) {
      stderr.writeln('Ошибка: $e');
      print('');
    }
  }
}

class Calculator {
  double calculate(double a, String op, double b) {
    switch (op) {
      case '+':
        return a + b;
      case '-':
        return a - b;
      case '*':
        return a * b;
      case '/':
        if (b == 0) {
          throw ArgumentError('Деление на ноль невозможно.');
        }
        return a / b;
      case '^':
        return math.pow(a, b).toDouble();
      case '%':
        if (b == 0) {
          throw ArgumentError('Деление по модулю на ноль невозможно.');
        }
        return a % b;
      default:
        throw ArgumentError('Неизвестная операция: $op');
    }
  }
}
