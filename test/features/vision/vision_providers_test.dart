import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_1/features/vision/vision_providers.dart';

void main() {
  group('YoloOverlayNotifier', () {
    test('initial state should be false', () {
      final notifier = YoloOverlayNotifier();
      expect(notifier.state, isFalse);
    });

    test('toggle() should change the state from false to true', () {
      final notifier = YoloOverlayNotifier();
      notifier.toggle();
      expect(notifier.state, isTrue);
    });

    test('toggle() should change the state from true to false', () {
      final notifier = YoloOverlayNotifier();
      notifier.enable();
      notifier.toggle();
      expect(notifier.state, isFalse);
    });

    test('enable() should set the state to true', () {
      final notifier = YoloOverlayNotifier();
      notifier.enable();
      expect(notifier.state, isTrue);
    });

    test('disable() should set the state to false', () {
      final notifier = YoloOverlayNotifier();
      notifier.enable(); // First enable it to verify disable works
      notifier.disable();
      expect(notifier.state, isFalse);
    });
  });
}
