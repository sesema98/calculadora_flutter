import 'package:flutter/material.dart';

enum CalculatorButtonTone { neutral, accent, operator, danger }

class CalculatorButton extends StatelessWidget {
  const CalculatorButton({
    super.key,
    required this.label,
    required this.onPressed,
    this.tone = CalculatorButtonTone.neutral,
  });

  final String label;
  final VoidCallback onPressed;
  final CalculatorButtonTone tone;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);

    return FilledButton(
      onPressed: onPressed,
      style: FilledButton.styleFrom(
        backgroundColor: _backgroundColor(theme),
        foregroundColor: _foregroundColor(theme),
        padding: EdgeInsets.zero,
        elevation: 0,
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(24)),
      ),
      child: Text(
        label,
        style: theme.textTheme.titleLarge?.copyWith(
          fontWeight: FontWeight.w700,
          fontSize: 24,
        ),
      ),
    );
  }

  Color _backgroundColor(ThemeData theme) {
    switch (tone) {
      case CalculatorButtonTone.accent:
      case CalculatorButtonTone.operator:
        return const Color(0xFFFFB51F);
      case CalculatorButtonTone.danger:
        return const Color(0xFFE23443);
      case CalculatorButtonTone.neutral:
        return const Color(0xFFF2F5F8);
    }
  }

  Color _foregroundColor(ThemeData theme) {
    switch (tone) {
      case CalculatorButtonTone.accent:
      case CalculatorButtonTone.operator:
      case CalculatorButtonTone.danger:
        return Colors.white;
      case CalculatorButtonTone.neutral:
        return Colors.black;
    }
  }
}
