import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_1/core/utils.dart';

void main() {
  group('formatTimestamp', () {
    test('formats time with double digits correctly', () {
      final dt = DateTime(2023, 10, 5, 14, 30, 45);
      expect(formatTimestamp(dt), '[14:30:45]');
    });

    test('pads single digits with leading zeros', () {
      final dt = DateTime(2023, 10, 5, 9, 5, 3);
      expect(formatTimestamp(dt), '[09:05:03]');
    });

    test('handles midnight correctly (00:00:00)', () {
      final dt = DateTime(2023, 10, 5, 0, 0, 0);
      expect(formatTimestamp(dt), '[00:00:00]');
    });

    test('handles end of day correctly (23:59:59)', () {
      final dt = DateTime(2023, 10, 5, 23, 59, 59);
      expect(formatTimestamp(dt), '[23:59:59]');
    });
  });
}
