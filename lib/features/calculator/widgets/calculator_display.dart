import 'package:flutter/material.dart';

class CalculatorDisplay extends StatelessWidget {
  const CalculatorDisplay({
    super.key,
    required this.expression,
    required this.value,
  });

  final String expression;
  final String value;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.end,
        mainAxisAlignment: MainAxisAlignment.end,
        children: [
          if (expression.isNotEmpty)
            Text(
              expression,
              textAlign: TextAlign.right,
              style: theme.textTheme.titleMedium?.copyWith(
                color: const Color(0xFFBBBFD6),
                fontWeight: FontWeight.w500,
              ),
            ),
          if (expression.isNotEmpty) const SizedBox(height: 16),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerRight,
            child: Text(
              value,
              key: const Key('display-value'),
              textAlign: TextAlign.right,
              style: theme.textTheme.displayLarge?.copyWith(
                color: Colors.white,
                fontWeight: FontWeight.w700,
                fontSize: 88,
              ),
            ),
          ),
        ],
      ),
    );
  }
}
