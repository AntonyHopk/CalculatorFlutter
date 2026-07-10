enum CalculatorOperation { add, subtract, multiply, divide }

extension CalculatorOperationExtension on CalculatorOperation {
  String get symbol {
    switch (this) {
      case CalculatorOperation.add:
        return '+';
      case CalculatorOperation.subtract:
        return '-';
      case CalculatorOperation.multiply:
        return '*';
      case CalculatorOperation.divide:
        return '/';
    }
  }
}
