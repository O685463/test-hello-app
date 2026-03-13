// Simple test application
void main() {
  final calculator = Calculator();

  print('Calculator Test');
  print('2 + 3 = ${calculator.add(2, 3)}');
  print('10 - 4 = ${calculator.subtract(10, 4)}');
  print('3 * 5 = ${calculator.multiply(3, 5)}');
  print('9 / 3 = ${calculator.divide(9, 3)}');
}

class Calculator {
  double add(double a, double b) => a + b;
  double subtract(double a, double b) => a - b;
  double multiply(double a, double b) => a * b;
  double divide(double a, double b) {
    if (b == 0) throw ArgumentError('Cannot divide by zero');
    return a / b;
  }
}
