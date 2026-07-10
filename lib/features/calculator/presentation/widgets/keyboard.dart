import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

import 'operation_button.dart';

class CalculatorKeyboard extends StatelessWidget {
  final ValueChanged<String> onNumberPressed;
  final ValueChanged<String> onSignPressed;

  final VoidCallback onDeletePressed;
  final VoidCallback onClearPressed;
  final VoidCallback onAbsPressed;
  final VoidCallback onCalculatePressed;

  const CalculatorKeyboard({
    super.key,
    required this.onNumberPressed,
    required this.onSignPressed,
    required this.onDeletePressed,
    required this.onClearPressed,
    required this.onAbsPressed,
    required this.onCalculatePressed,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child:Column(
      children: [
        Expanded(
          flex: 1,
          child: Row(
            children: [
              OperationButton(text: '⌫', onPressed: onDeletePressed),
              const SizedBox(height: 15),
              OperationButton(text: 'C', onPressed: onClearPressed),
              const SizedBox(height: 15),
              OperationButton(text: '%', onPressed: () => onSignPressed('%')),
              const SizedBox(height: 15),
              OperationButton(
                text: '/',
                onPressed: () => onSignPressed('/'),
              ),
            ],
          ),
        ),
        Expanded(
          flex: 1,
          child: Row(
            children: [
              OperationButton(text: '7', onPressed: () => onNumberPressed('7')),
              const SizedBox(height: 15),
              OperationButton(text: '8', onPressed: () => onNumberPressed('8')),
              const SizedBox(height: 15),
              OperationButton(text: '9', onPressed: () => onNumberPressed('9')),
              const SizedBox(height: 15),
              OperationButton(text: '*', onPressed: () => onSignPressed('*')),
            ],
          ),
        ),
        Expanded(
          flex: 1,
          child: Row(
            children: [
              OperationButton(text: '4', onPressed: () => onNumberPressed('4')),
              const SizedBox(height: 15),
              OperationButton(text: '5', onPressed: () => onNumberPressed('5')),
              const SizedBox(height: 15),
              OperationButton(text: '6', onPressed: () => onNumberPressed('6')),
              const SizedBox(height: 15),
              OperationButton(text: '-', onPressed: () => onSignPressed('-')),
            ],
          ),
        ),
        Expanded(
          flex: 1,
          child: Row(
            children: [
              OperationButton(text: '1', onPressed: () => onNumberPressed('1')),
              const SizedBox(height: 15),
              OperationButton(text: '2', onPressed: () => onNumberPressed('2')),
              const SizedBox(height: 15),
              OperationButton(text: '3', onPressed: () => onNumberPressed('3')),
              const SizedBox(height: 15),
              OperationButton(text: '+', onPressed: () => onSignPressed('+')),
            ],
          ),
        ),
        Expanded(
          flex: 1,
          child: Row(
            children: [
              OperationButton(text: '+/-', onPressed: onAbsPressed),
              const SizedBox(height: 15),
              OperationButton(text: '0', onPressed: () => onNumberPressed('0')),
              const SizedBox(height: 15),
              OperationButton(text: '.', onPressed: () => onSignPressed('.')),
              const SizedBox(height: 15),
              OperationButton(text: '=', onPressed: onCalculatePressed),
            ],
          ),
        ),
      ],
    ),
    );
  }
}
