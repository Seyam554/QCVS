import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_1/core/utils.dart';

void main() {
  group('isValidStreamUrl', () {
    test('returns true for valid http url', () {
      expect(isValidStreamUrl('http://192.168.1.1:8080/stream'), isTrue);
    });

    test('returns true for valid https url', () {
      expect(isValidStreamUrl('https://example.com/video'), isTrue);
    });

    test('returns false for javascript scheme', () {
      expect(isValidStreamUrl('javascript:alert("XSS")'), isFalse);
    });

    test('returns false for file scheme', () {
      expect(isValidStreamUrl('file:///etc/passwd'), isFalse);
    });

    test('returns false for empty string', () {
      expect(isValidStreamUrl(''), isFalse);
    });

    test('returns false for invalid url format', () {
      expect(isValidStreamUrl('not_a_url'), isFalse);
    });
  });
}
