import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_1/core/utils.dart';

void main() {
  group('isValidStreamUrl', () {
    test('returns true for valid http URLs', () {
      expect(isValidStreamUrl('http://192.168.1.1/stream'), isTrue);
      expect(isValidStreamUrl('http://example.com/video'), isTrue);
    });

    test('returns true for valid https URLs', () {
      expect(isValidStreamUrl('https://192.168.1.1/stream'), isTrue);
      expect(isValidStreamUrl('https://example.com/video'), isTrue);
    });

    test('returns false for non-http/https schemes', () {
      expect(isValidStreamUrl('javascript:alert(1)'), isFalse);
      expect(isValidStreamUrl('data:text/html,<script>alert(1)</script>'), isFalse);
      expect(isValidStreamUrl('file:///etc/passwd'), isFalse);
      expect(isValidStreamUrl('ftp://example.com/video'), isFalse);
    });

    test('returns false for empty or invalid URLs', () {
      expect(isValidStreamUrl(''), isFalse);
      expect(isValidStreamUrl('   '), isFalse);
    });
  });
}
