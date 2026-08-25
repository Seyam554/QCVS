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
      expect(notifier.state, equals(kCameraStreamUrl));
    });

    test('setUrl updates state to new value', () {
      const newUrl = 'http://192.168.1.100:8080/stream';
      notifier.setUrl(newUrl);
      expect(notifier.state, equals(newUrl));
    });

    test('setUrl trims whitespace', () {
      const newUrl = '  http://192.168.1.100:8080/stream  ';
      notifier.setUrl(newUrl);
      expect(notifier.state, equals('http://192.168.1.100:8080/stream'));
    });

    test('setUrl ignores empty strings', () {
      notifier.setUrl('');
      expect(notifier.state, equals(kCameraStreamUrl));
    });

    test('setUrl ignores strings with only whitespace', () {
      notifier.setUrl('   ');
      expect(notifier.state, equals(kCameraStreamUrl));
    });

    test('setUrl does not update state if new trimmed value is the same as current state', () {
      const newUrl = 'http://192.168.1.100:8080/stream';
      notifier.setUrl(newUrl);
      expect(notifier.state, equals(newUrl));

      notifier.setUrl('  $newUrl  ');
      expect(notifier.state, equals(newUrl));
    });
  });
}
