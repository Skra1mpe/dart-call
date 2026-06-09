import 'dart:html';

void main() {
  final display = querySelector('#display') as DivElement;
  final buttons = querySelectorAll('button');

  void updateDisplay(String value) {
    display.text = value;
  }

  String currentExpression = '0';

  String sanitize(String value) {
    return value
        .replaceAll('×', '*')
        .replaceAll('÷', '/')
        .replaceAll('%', '/100');
  }

  num evaluate(String expression) {
    final cleaned = sanitize(expression).replaceAll(' ', '');
    final tokens = cleaned.split(RegExp(r'(?<=[-+*/%])|(?=[-+*/%])'));
    final values = <double>[];
    final ops = <String>[];

    int precedence(String op) {
      if (op == '+' || op == '-') return 1;
      if (op == '*' || op == '/' || op == '%') return 2;
      return 0;
    }

    void applyOp() {
      final b = values.removeLast();
      final a = values.removeLast();
      final op = ops.removeLast();
      switch (op) {
        case '+':
          values.add(a + b);
          break;
        case '-':
          values.add(a - b);
          break;
        case '*':
          values.add(a * b);
          break;
        case '/':
          if (b == 0) throw ArgumentError('Деление на ноль');
          values.add(a / b);
          break;
        case '%':
          if (b == 0) throw ArgumentError('Деление по модулю на ноль');
          values.add(a % b);
          break;
      }
    }

    for (final token in tokens.where((t) => t.isNotEmpty)) {
      if (RegExp(r'^\d+(\.\d+)?$').hasMatch(token)) {
        values.add(double.parse(token));
      } else if (token == '(' || token == ')') {
        // basic parentheses are not used in this UI, so ignore them
      } else {
        while (ops.isNotEmpty && precedence(ops.last) >= precedence(token)) {
          applyOp();
        }
        ops.add(token);
      }
    }

    while (ops.isNotEmpty) {
      applyOp();
    }

    if (values.length != 1) throw ArgumentError('Неверное выражение');
    return values.last;
  }

  void handleButton(MouseEvent event) {
    final target = event.currentTarget as ButtonElement;
    final action = target.getAttribute('data-action');
    final value = target.getAttribute('data-value');

    if (action == 'clear') {
      currentExpression = '0';
      updateDisplay(currentExpression);
      return;
    }

    if (action == 'backspace') {
      if (currentExpression.length <= 1) {
        currentExpression = '0';
      } else {
        currentExpression = currentExpression.substring(
          0,
          currentExpression.length - 1,
        );
      }
      updateDisplay(currentExpression);
      return;
    }

    if (action == 'equals') {
      try {
        final result = evaluate(currentExpression);
        currentExpression = result.toString();
        updateDisplay(currentExpression);
      } on ArgumentError catch (e) {
        currentExpression = '0';
        updateDisplay('Ошибка');
        print(e.message);
      }
      return;
    }

    final next = value ?? '';
    if (currentExpression == '0' && next != '.' && !'+-*/%'.contains(next)) {
      currentExpression = next;
    } else {
      currentExpression += next;
    }
    updateDisplay(currentExpression);
  }

  for (final button in buttons) {
    button.onClick.listen(handleButton);
  }
}
