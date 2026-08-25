import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_1/features/vision/vision_providers.dart';
import 'package:flutter_application_1/core/constants.dart';

void main() {
  group('CameraStreamUrlNotifier', () {
    test('initial state is kCameraStreamUrl', () {
      final notifier = CameraStreamUrlNotifier();
      expect(notifier.state, kCameraStreamUrl);
    });

    test('updates state with valid http url', () {
      final notifier = CameraStreamUrlNotifier();
      const validUrl = 'http://10.0.0.1/stream';
      notifier.setUrl(validUrl);
      expect(notifier.state, validUrl);
    });

    test('updates state with valid https url', () {
      final notifier = CameraStreamUrlNotifier();
      const validUrl = 'https://secure-stream.local/video';
      notifier.setUrl(validUrl);
      expect(notifier.state, validUrl);
    });

    test('does not update state with javascript url', () {
      final notifier = CameraStreamUrlNotifier();
      final initialState = notifier.state;
      notifier.setUrl('javascript:alert("XSS")');
      expect(notifier.state, initialState);
    });

    test('does not update state with empty string', () {
      final notifier = CameraStreamUrlNotifier();
      final initialState = notifier.state;
      notifier.setUrl('   ');
      expect(notifier.state, initialState);
    });
  });
}
