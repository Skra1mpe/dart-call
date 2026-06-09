import 'package:test/test.dart';
import 'package:dart_calculator/main.dart';

void main() {
  group('Calculator', () {
    final calculator = Calculator();

    test('складывает числа', () {
      expect(calculator.calculate(2, '+', 3), 5);
    });

    test('вычитает числа', () {
      expect(calculator.calculate(10, '-', 4), 6);
    });

    test('умножает числа', () {
      expect(calculator.calculate(4, '*', 5), 20);
    });

    test('делит числа', () {
      expect(calculator.calculate(8, '/', 2), 4);
    });

    test('возводит в степень', () {
      expect(calculator.calculate(2, '^', 3), 8);
    });

    test('бросает ошибку при делении на ноль', () {
      expect(() => calculator.calculate(5, '/', 0), throwsArgumentError);
    });
  });
}
