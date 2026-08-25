import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_1/core/utils.dart'; // Adjust path based on app name

void main() {
  group('isValidStreamUrl', () {
    test('returns true for valid http urls', () {
      expect(isValidStreamUrl('http://192.168.1.100/stream'), isTrue);
      expect(isValidStreamUrl('http://example.com:81/video'), isTrue);
    });

    test('returns true for valid https urls', () {
      expect(isValidStreamUrl('https://secure-stream.local/mjpeg'), isTrue);
      expect(isValidStreamUrl('https://localhost:8080/'), isTrue);
    });

    test('returns false for invalid schemes', () {
      expect(isValidStreamUrl('ftp://192.168.1.1/stream'), isFalse);
      expect(isValidStreamUrl('javascript:alert(1)'), isFalse);
      expect(isValidStreamUrl('file:///etc/passwd'), isFalse);
      expect(isValidStreamUrl('data:text/html,<html>'), isFalse);
    });

    test('returns false for relative urls', () {
      expect(isValidStreamUrl('/stream'), isFalse);
      expect(isValidStreamUrl('stream.mjpeg'), isFalse);
      expect(isValidStreamUrl(''), isFalse);
    });
  });
}
