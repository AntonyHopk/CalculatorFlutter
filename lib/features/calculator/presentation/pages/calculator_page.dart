import 'package:flutter/material.dart';
import 'package:math_expressions/math_expressions.dart';
import 'package:untitled14/features/calculator/presentation/widgets/calculator_input_field.dart';
import 'package:untitled14/features/calculator/presentation/widgets/keyboard.dart';

class CalculatorPage extends StatefulWidget {
  const CalculatorPage({super.key});

  @override
  State<StatefulWidget> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  final TextEditingController _inputFieldController = TextEditingController(
    text: '0',
  );

  @override
  void dispose() {
    _inputFieldController.dispose();
    super.dispose();
  }
  void _calculate() {
    ExpressionParser p = GrammarParser();
    Expression exp = p.parse(_inputFieldController.text);

    var context = ContextModel();
    var evaluator = RealEvaluator(context);
    num eval = evaluator.evaluate(exp);
    _inputFieldController.text = eval.toString();
  }

  void _onNumberPressed(String number) {
    setState(() {
      if (_inputFieldController.text != '0') {
        _inputFieldController.text = _inputFieldController.text += number;
      } else {
        _inputFieldController.text = number;
      }
    });
  }

  void _onSignPressed(String sign) {
    var lastChar = _inputFieldController.text.substring(
      _inputFieldController.text.length - 1,
      _inputFieldController.text.length,
    );

    if (lastSymbolIsMathOrDot(lastChar)) {
      _inputFieldController.text = _inputFieldController.text.replaceRange(
        _inputFieldController.text.length - 1,
        _inputFieldController.text.length,
        sign,
      );
    } else {
      _inputFieldController.text = _inputFieldController.text += sign;
    }
  }

  bool lastSymbolIsMathOrDot(String text) {
    return '+-*/.%'.contains(text);
  }

  void _clearField() {
    _inputFieldController.text = '0';
  }

  void _deleteSubstr() {
    if (_inputFieldController.text.length > 1) {
      _inputFieldController.text = _inputFieldController.text.substring(
        0,
        _inputFieldController.text.length - 1,
      );
    } else {
      _inputFieldController.text = '0';
    }
  }

  void _abs() {
    final String text = _inputFieldController.text;

    if (text.startsWith('-')) {
      _inputFieldController.text = text.substring(1);
    } else if (text != '0') {
      _inputFieldController.text = '-$text';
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
              controller: _inputFieldController,
              label: "Result",
              readOnly: true,
            ),
            CalculatorKeyboard(
              onNumberPressed: _onNumberPressed,
              onSignPressed: _onSignPressed,
              onDeletePressed: _deleteSubstr,
              onClearPressed: _clearField,
              onAbsPressed: _abs,
              onCalculatePressed: _calculate,
            ),
          ],
        ),
      ),
    );
  }
}
