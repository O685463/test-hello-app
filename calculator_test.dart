// Unit tests for Calculator
void main() {
  testAdd();
  testSubtract();
  testMultiply();
  testDivide();
  print('All tests passed!');
}

void testAdd() {
  final calc = Calculator();
  assert(calc.add(1, 2) == 3, 'add failed');
  assert(calc.add(-1, 1) == 0, 'add with negatives failed');
  print('testAdd: OK');
}

void testSubtract() {
  final calc = Calculator();
  assert(calc.subtract(5, 3) == 2, 'subtract failed');
  print('testSubtract: OK');
}

void testMultiply() {
  final calc = Calculator();
  assert(calc.multiply(4, 3) == 12, 'multiply failed');
  print('testMultiply: OK');
}

void testDivide() {
  final calc = Calculator();
  assert(calc.divide(10, 2) == 5, 'divide failed');
  print('testDivide: OK');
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
