// Basic smoke test for The Vision dashboard.
//
// Verifies the app bootstraps correctly and renders the
// dashboard title text.

import 'dart:ui';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import 'package:flutter_application_1/main.dart';

void main() {
  testWidgets('Dashboard renders title', (WidgetTester tester) async {
    // Set a larger surface size to prevent layout overflow errors during tests.
    tester.view.physicalSize = const Size(1920, 1080);
    tester.view.devicePixelRatio = 1.0;

    // Build our app wrapped in ProviderScope and trigger a frame.
    await tester.pumpWidget(
      const ProviderScope(child: VisionApp()),
    );

    // Verify the header title is rendered.
    expect(find.text('VISION // QUADRUPED CONTROLLER'), findsOneWidget);

    // Reset surface size
    addTearDown(tester.view.resetPhysicalSize);
    addTearDown(tester.view.resetDevicePixelRatio);
  });
}
