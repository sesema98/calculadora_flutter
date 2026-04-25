import 'package:flutter/material.dart';

import '../models/calculator_operation.dart';
import '../widgets/calculator_button.dart';
import '../widgets/calculator_display.dart';

class CalculatorPage extends StatefulWidget {
  const CalculatorPage({super.key});

  @override
  State<CalculatorPage> createState() => _CalculatorPageState();
}

class _CalculatorPageState extends State<CalculatorPage> {
  String _displayValue = '0';
  String _expression = '';
  double? _storedValue;
  CalculatorOperation? _pendingOperation;
  bool _shouldResetDisplay = false;
  bool _isShowingError = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            Expanded(
              flex: 5,
              child: CalculatorDisplay(
                expression: _expression,
                value: _displayValue,
              ),
            ),
            Container(height: 2, color: const Color(0xFF4A4D6B)),
            Expanded(
              flex: 7,
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: _CalculatorKeyboard(rows: _buildRows()),
              ),
            ),
          ],
        ),
      ),
    );
  }

  List<List<_CalculatorButtonData>> _buildRows() {
    return [
      [
        _CalculatorButtonData(label: '7', onPressed: () => _appendDigits('7')),
        _CalculatorButtonData(label: '8', onPressed: () => _appendDigits('8')),
        _CalculatorButtonData(label: '9', onPressed: () => _appendDigits('9')),
        _CalculatorButtonData(
          label: '/',
          onPressed: () => _selectOperation(CalculatorOperation.divide),
          tone: CalculatorButtonTone.operator,
        ),
      ],
      [
        _CalculatorButtonData(label: '4', onPressed: () => _appendDigits('4')),
        _CalculatorButtonData(label: '5', onPressed: () => _appendDigits('5')),
        _CalculatorButtonData(label: '6', onPressed: () => _appendDigits('6')),
        _CalculatorButtonData(
          label: '×',
          onPressed: () => _selectOperation(CalculatorOperation.multiply),
          tone: CalculatorButtonTone.operator,
        ),
      ],
      [
        _CalculatorButtonData(label: '1', onPressed: () => _appendDigits('1')),
        _CalculatorButtonData(label: '2', onPressed: () => _appendDigits('2')),
        _CalculatorButtonData(label: '3', onPressed: () => _appendDigits('3')),
        _CalculatorButtonData(
          label: '-',
          onPressed: () => _selectOperation(CalculatorOperation.subtract),
          tone: CalculatorButtonTone.operator,
        ),
      ],
      [
        _CalculatorButtonData(
          label: '0',
          onPressed: () => _appendDigits('0'),
          flex: 2,
        ),
        _CalculatorButtonData(label: '.', onPressed: _appendDecimalPoint),
        _CalculatorButtonData(
          label: '+',
          onPressed: () => _selectOperation(CalculatorOperation.add),
          tone: CalculatorButtonTone.operator,
        ),
      ],
      [
        _CalculatorButtonData(
          label: 'C',
          onPressed: _clearAll,
          tone: CalculatorButtonTone.danger,
          flex: 2,
        ),
        _CalculatorButtonData(
          label: '=',
          onPressed: _calculateResult,
          tone: CalculatorButtonTone.accent,
          flex: 2,
        ),
      ],
    ];
  }

  void _appendDigits(String digits) {
    setState(() {
      _prepareForTyping();

      if (_displayValue == '0') {
        _displayValue = digits;
        return;
      }

      _displayValue += digits;
    });
  }

  void _appendDecimalPoint() {
    setState(() {
      _prepareForTyping();

      if (_displayValue.contains('.')) {
        return;
      }

      _displayValue = '$_displayValue.';
    });
  }

  void _selectOperation(CalculatorOperation operation) {
    setState(() {
      if (_isShowingError) {
        _clearAllState();
      }

      final currentValue = _parseDisplayValue();

      if (_pendingOperation != null &&
          _storedValue != null &&
          !_shouldResetDisplay) {
        final chainedResult = _evaluate(
          left: _storedValue!,
          right: currentValue,
          operation: _pendingOperation!,
        );

        if (chainedResult == null) {
          return;
        }

        _storedValue = chainedResult;
        _displayValue = _formatNumber(chainedResult);
      } else {
        _storedValue ??= currentValue;
      }

      _pendingOperation = operation;
      _expression = '${_formatNumber(_storedValue!)} ${operation.symbol}';
      _shouldResetDisplay = true;
    });
  }

  void _calculateResult() {
    setState(() {
      if (_pendingOperation == null ||
          _storedValue == null ||
          _isShowingError) {
        return;
      }

      final leftValue = _storedValue!;
      final rightValue = _parseDisplayValue();
      final operation = _pendingOperation!;
      final expression =
          '${_formatNumber(leftValue)} ${operation.symbol} ${_formatNumber(rightValue)}';
      final result = _evaluate(
        left: leftValue,
        right: rightValue,
        operation: operation,
      );

      if (result == null) {
        return;
      }

      final formattedResult = _formatNumber(result);
      _displayValue = formattedResult;
      _expression = '$expression =';
      _storedValue = null;
      _pendingOperation = null;
      _shouldResetDisplay = true;
    });
  }

  void _clearAll() {
    setState(_clearAllState);
  }

  void _clearAllState() {
    _displayValue = '0';
    _expression = '';
    _storedValue = null;
    _pendingOperation = null;
    _shouldResetDisplay = false;
    _isShowingError = false;
  }

  void _prepareForTyping() {
    if (_isShowingError) {
      _clearAllState();
    }

    if (_shouldResetDisplay) {
      _displayValue = '0';
      _shouldResetDisplay = false;

      if (_pendingOperation == null) {
        _expression = '';
      }
    }
  }

  double _parseDisplayValue() {
    return double.parse(_displayValue);
  }

  double? _evaluate({
    required double left,
    required double right,
    required CalculatorOperation operation,
  }) {
    if (operation == CalculatorOperation.divide && right == 0) {
      _showError('No se puede dividir por cero');
      return null;
    }

    return operation.calculate(left, right);
  }

  void _showError(String message) {
    _displayValue = 'Error';
    _expression = message;
    _storedValue = null;
    _pendingOperation = null;
    _shouldResetDisplay = true;
    _isShowingError = true;
  }

  String _formatNumber(double value) {
    if (value == value.truncateToDouble()) {
      return value.toInt().toString();
    }

    return value.toStringAsFixed(4).replaceFirst(RegExp(r'\.?0+$'), '');
  }
}

class _CalculatorKeyboard extends StatelessWidget {
  const _CalculatorKeyboard({required this.rows});

  final List<List<_CalculatorButtonData>> rows;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        for (var rowIndex = 0; rowIndex < rows.length; rowIndex++) ...[
          Expanded(
            child: Row(
              children: [
                for (
                  var buttonIndex = 0;
                  buttonIndex < rows[rowIndex].length;
                  buttonIndex++
                ) ...[
                  Expanded(
                    flex: rows[rowIndex][buttonIndex].flex,
                    child: CalculatorButton(
                      label: rows[rowIndex][buttonIndex].label,
                      onPressed: rows[rowIndex][buttonIndex].onPressed,
                      tone: rows[rowIndex][buttonIndex].tone,
                    ),
                  ),
                  if (buttonIndex < rows[rowIndex].length - 1)
                    const SizedBox(width: 16),
                ],
              ],
            ),
          ),
          if (rowIndex < rows.length - 1) const SizedBox(height: 16),
        ],
      ],
    );
  }
}

class _CalculatorButtonData {
  const _CalculatorButtonData({
    required this.label,
    required this.onPressed,
    this.tone = CalculatorButtonTone.neutral,
    this.flex = 1,
  });

  final String label;
  final VoidCallback onPressed;
  final CalculatorButtonTone tone;
  final int flex;
}
