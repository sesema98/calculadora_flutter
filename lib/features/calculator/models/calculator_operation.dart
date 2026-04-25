enum CalculatorOperation {
  add('+'),
  subtract('-'),
  multiply('×'),
  divide('/');

  const CalculatorOperation(this.symbol);

  final String symbol;

  double calculate(double left, double right) {
    switch (this) {
      case CalculatorOperation.add:
        return left + right;
      case CalculatorOperation.subtract:
        return left - right;
      case CalculatorOperation.multiply:
        return left * right;
      case CalculatorOperation.divide:
        return left / right;
    }
  }
}
