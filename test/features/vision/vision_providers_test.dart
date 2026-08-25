import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:flutter_application_1/features/vision/vision_providers.dart';
import 'package:flutter_application_1/core/constants.dart';

void main() {
  group('CameraStreamUrlNotifier', () {
    test('initial state is kCameraStreamUrl', () {
      final notifier = CameraStreamUrlNotifier();
      expect(notifier.state, equals(kCameraStreamUrl));
    });

    test('accepts valid http URL', () {
      final notifier = CameraStreamUrlNotifier();
      final validUrl = 'http://example.com/stream';
      notifier.setUrl(validUrl);
      expect(notifier.state, equals(validUrl));
    });

    test('accepts valid https URL', () {
      final notifier = CameraStreamUrlNotifier();
      final validUrl = 'https://example.com/stream';
      notifier.setUrl(validUrl);
      expect(notifier.state, equals(validUrl));
    });

    test('rejects javascript: URL', () {
      final notifier = CameraStreamUrlNotifier();
      final invalidUrl = 'javascript:alert(1)';
      notifier.setUrl(invalidUrl);
      expect(notifier.state, equals(kCameraStreamUrl));
    });

    test('rejects file: URL', () {
      final notifier = CameraStreamUrlNotifier();
      final invalidUrl = 'file:///etc/passwd';
      notifier.setUrl(invalidUrl);
      expect(notifier.state, equals(kCameraStreamUrl));
    });

    test('rejects data: URL', () {
      final notifier = CameraStreamUrlNotifier();
      final invalidUrl = 'data:text/html,<script>alert(1)</script>';
      notifier.setUrl(invalidUrl);
      expect(notifier.state, equals(kCameraStreamUrl));
    });

    test('trims whitespace for valid URLs', () {
      final notifier = CameraStreamUrlNotifier();
      final validUrl = '  https://example.com/stream  ';
      notifier.setUrl(validUrl);
      expect(notifier.state, equals('https://example.com/stream'));
    });
  });
}
