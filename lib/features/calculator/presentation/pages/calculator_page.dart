import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:math_expressions/math_expressions.dart';
import 'package:untitled14/features/calculator/domain/calculator_operation.dart';
import 'package:untitled14/features/calculator/domain/calculator_service.dart';
import 'package:untitled14/features/calculator/presentation/widgets/calculator_input_field.dart';
import 'package:untitled14/features/calculator/presentation/widgets/operation_button.dart';

class CalculatorPage extends StatefulWidget {
  const CalculatorPage({super.key});

  @override
  State<StatefulWidget> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  final TextEditingController _firstNumberController = TextEditingController(
    text: '0',
  );
  final TextEditingController _secondNumberController = TextEditingController();
  final TextEditingController _resultNumberController = TextEditingController();

  final CalculatorService _calculatorService = const CalculatorService();

  @override
  void dispose() {
    _firstNumberController.dispose();
    _secondNumberController.dispose();
    _resultNumberController.dispose();
    super.dispose();
  }

  void _calculate() {
    ExpressionParser p = GrammarParser();
    Expression exp = p.parse(_firstNumberController.text);

    var context = ContextModel();
    var evaluator = RealEvaluator(context);
    num eval = evaluator.evaluate(exp);
    _firstNumberController.text = eval.toString();
  }

  void _onNumberPressed(String number) {
    setState(() {
      if (_firstNumberController.text != '0') {
        _firstNumberController.text = _firstNumberController.text += number;
      } else {
        _firstNumberController.text = number;
      }
    });
  }

  void _onSignPressed(String number) {
    var lastChar = _firstNumberController.text.substring(
      _firstNumberController.text.length - 1,
      _firstNumberController.text.length,
    );

    if (lastSymbolIsMathOrDot(lastChar)) {
      _firstNumberController.text = _firstNumberController.text.replaceRange(
        _firstNumberController.text.length - 1,
        _firstNumberController.text.length,
        number,
      );
    } else {
      _firstNumberController.text = _firstNumberController.text += number;
    }
  }

  bool lastSymbolIsMathOrDot(String text) {
    return '+-*/.%'.contains(text);
  }

  void _clearField() {
    _firstNumberController.text = '0';
  }

  void _deleteSubstr() {
    if (_firstNumberController.text.length > 1) {
      _firstNumberController.text = _firstNumberController.text.substring(
        0,
        _firstNumberController.text.length - 1,
      );
    } else {
      _firstNumberController.text = '0';
    }
  }
  void _abs(){
      final String text = _firstNumberController.text;

      if (text.startsWith('-')) {
        _firstNumberController.text = text.substring(1);
      } else if (text != '0') {
        _firstNumberController.text = '-$text';
      }
    }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Calculator app"), centerTitle: true),
      body: Padding(
        padding: EdgeInsets.all(20),
        child: Column(
          children: [
            CalculatorInputField(
              controller: _firstNumberController,
              label: "First chislo",
            ),
            const SizedBox(height: 15),
            Expanded(
              flex: 1,
              child: Row(
                children: [
                  OperationButton(
                    text: '<',
                    onPressed: () {
                      _deleteSubstr();
                    },
                  ),
                  const SizedBox(height: 15),
                  OperationButton(
                    text: 'X',
                    onPressed: () {
                      _clearField();
                    },
                  ),
                  const SizedBox(height: 15),
                  OperationButton(
                    text: '%',
                    onPressed: () {
                      _onSignPressed('%');
                    },
                  ),
                  const SizedBox(height: 15),
                  OperationButton(
                    text: CalculatorOperation.divide.symbol,
                    onPressed: () {
                      _onSignPressed('/');
                    },
                  ),
                ],
              ),
            ),
            Expanded(
              flex: 1,
              child: Row(
                children: [
                  OperationButton(
                    text: '7',
                    onPressed: () {
                      _onNumberPressed('7');
                    },
                  ),
                  const SizedBox(height: 15),
                  OperationButton(
                    text: '8',
                    onPressed: () {
                      _onNumberPressed('8');
                    },
                  ),
                  const SizedBox(height: 15),
                  OperationButton(
                    text: '9',
                    onPressed: () {
                      _onNumberPressed('9');
                    },
                  ),
                  const SizedBox(height: 15),
                  OperationButton(
                    text: '*',
                    onPressed: () {
                      _onSignPressed('*');
                    },
                  ),
                ],
              ),
            ),
            Expanded(
              flex: 1,
              child: Row(
                children: [
                  OperationButton(
                    text: '4',
                    onPressed: () {
                      _onNumberPressed('4');
                    },
                  ),
                  const SizedBox(height: 15),
                  OperationButton(
                    text: '5',
                    onPressed: () {
                      _onNumberPressed('5');
                    },
                  ),
                  const SizedBox(height: 15),
                  OperationButton(
                    text: '6',
                    onPressed: () {
                      _onNumberPressed('6');
                    },
                  ),
                  const SizedBox(height: 15),
                  OperationButton(
                    text: '-',
                    onPressed: () {
                      _onSignPressed('-');
                    },
                  ),
                ],
              ),
            ),
            Expanded(
              flex: 1,
              child: Row(
                children: [
                  OperationButton(
                    text: '1',
                    onPressed: () {
                      _onNumberPressed('1');
                    },
                  ),
                  const SizedBox(height: 15),
                  OperationButton(
                    text: '2',
                    onPressed: () {
                      _onNumberPressed('2');
                    },
                  ),
                  const SizedBox(height: 15),
                  OperationButton(
                    text: '3',
                    onPressed: () {
                      _onNumberPressed('3');
                    },
                  ),
                  const SizedBox(height: 15),
                  OperationButton(
                    text: '+',
                    onPressed: () {
                      _onSignPressed('+');
                    },
                  ),
                ],
              ),
            ),
            Expanded(
              flex: 1,
              child: Row(
                children: [
                  OperationButton(
                    text: '+/-',
                    onPressed: () {
                      _abs();
                    },
                  ),
                  const SizedBox(height: 15),
                  OperationButton(
                    text: '0',
                    onPressed: () {
                      _onNumberPressed('0');
                    },
                  ),
                  const SizedBox(height: 15),
                  OperationButton(
                    text: '.',
                    onPressed: () {
                      _onSignPressed('.');
                    },
                  ),
                  const SizedBox(height: 15),
                  OperationButton(
                    text: '=',
                    onPressed: () {
                      _calculate();
                    },
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  double? _parseNumber(String text) {
    final String normalizedValue = text.replaceAll(',', '.');
    return double.tryParse(normalizedValue);
  }

  void _showError(String s) {
    _resultNumberController.clear();
    ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text(s)));
  }

  String _formatResult(double result) {
    if (result % 1 == 0) {
      return result.toInt().toString();
    }
    return result.toStringAsFixed(2);
  }
}
