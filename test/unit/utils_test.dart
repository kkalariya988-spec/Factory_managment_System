import 'package:flutter_test/flutter_test.dart';
import 'package:factory_monitering/core/utils/validators.dart';
import 'package:factory_monitering/core/utils/formatters.dart';

void main() {
  group('Validators Utility', () {
    test('validates email correctly', () {
      expect(Validators.email(null), 'Email is required');
      expect(Validators.email(''), 'Email is required');
      expect(Validators.email('invalid-email'), 'Enter a valid email address');
      expect(Validators.email('test@factory.com'), isNull);
    });

    test('validates required fields', () {
      expect(Validators.required(null, 'Machine Name'), 'Machine Name is required');
      expect(Validators.required('', 'Machine Name'), 'Machine Name is required');
      expect(Validators.required('CNC Milling 01', 'Machine Name'), isNull);
    });

    test('validates password length', () {
      expect(Validators.password(null), 'Password is required');
      expect(Validators.password('123'), 'Password must be at least 6 characters');
      expect(Validators.password('123456'), isNull);
    });

    test('validates numbers', () {
      expect(Validators.number(null, 'Quantity'), 'Quantity is required');
      expect(Validators.number('abc', 'Quantity'), 'Enter a valid number');
      expect(Validators.number('50', 'Quantity'), isNull);
    });
  });

  group('Formatters Utility', () {
    test('formats dates and currency cleanly', () {
      final date = DateTime(2026, 11, 28);
      expect(Formatters.formatDate(date), '2026-11-28');
      expect(Formatters.formatCurrency(1500), '\$1500.00');
      expect(Formatters.formatQuantity(100, 'units'), '100 units');
    });
  });
}
