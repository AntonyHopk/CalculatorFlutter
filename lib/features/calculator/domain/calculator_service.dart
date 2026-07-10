import 'package:untitled14/features/calculator/domain/calculator_operation.dart';

class CalculatorService {
  const CalculatorService();

  double calculate({required double firstNum, required double secondNum, required CalculatorOperation operation,}) {
    switch (operation) {
      case CalculatorOperation.add:
        return firstNum + secondNum;
      case CalculatorOperation.subtract:
        return firstNum - secondNum;
      case CalculatorOperation.multiply:
        return firstNum * secondNum;
      case CalculatorOperation.divide:
        if (secondNum == 0) {
          throw ArgumentError("Na nol delit nelzya");
        }
        return firstNum / secondNum;
    }
  }
}
