import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_1/features/vision/vision_providers.dart';
import 'package:flutter_application_1/core/constants.dart';

void main() {
  group('CameraStreamUrlNotifier', () {
    late CameraStreamUrlNotifier notifier;

    setUp(() {
      notifier = CameraStreamUrlNotifier();
    });

    test('initial state is kCameraStreamUrl', () {
      expect(notifier.state, kCameraStreamUrl);
    });

    test('setUrl updates state for valid http url', () {
      const validUrl = 'http://example.com/stream';
      notifier.setUrl(validUrl);
      expect(notifier.state, validUrl);
    });

    test('setUrl updates state for valid https url', () {
      const validUrl = 'https://example.com/stream';
      notifier.setUrl(validUrl);
      expect(notifier.state, validUrl);
    });

    test('setUrl trims whitespace before validating', () {
      const validUrl = '  https://example.com/stream  ';
      notifier.setUrl(validUrl);
      expect(notifier.state, 'https://example.com/stream');
    });

    test('setUrl ignores empty string', () {
      notifier.setUrl('');
      expect(notifier.state, kCameraStreamUrl);
    });

    test('setUrl ignores whitespace-only string', () {
      notifier.setUrl('   ');
      expect(notifier.state, kCameraStreamUrl);
    });

    test('setUrl ignores javascript: url', () {
      notifier.setUrl('javascript:alert(1)');
      expect(notifier.state, kCameraStreamUrl);
    });

    test('setUrl ignores data: url', () {
      notifier.setUrl('data:text/html,<script>alert(1)</script>');
      expect(notifier.state, kCameraStreamUrl);
    });

    test('setUrl ignores file: url', () {
      notifier.setUrl('file:///etc/passwd');
      expect(notifier.state, kCameraStreamUrl);
    });

    test('setUrl ignores invalid url format', () {
      notifier.setUrl('not a url');
      expect(notifier.state, kCameraStreamUrl);
    });
  });
}
