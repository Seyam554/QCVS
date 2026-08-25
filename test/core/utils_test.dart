import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:flutter_application_1/core/utils.dart';
import 'package:flutter_application_1/core/theme.dart';

void main() {
  group('GlassPanel', () {
    testWidgets('renders its child', (WidgetTester tester) async {
      const childKey = Key('child-key');

      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: GlassPanel(
              child: Text('Test Child', key: childKey),
            ),
          ),
        ),
      );

      expect(find.byKey(childKey), findsOneWidget);
      expect(find.text('Test Child'), findsOneWidget);
    });

    testWidgets('applies default parameters correctly', (WidgetTester tester) async {
      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: GlassPanel(
              child: Text('Test'),
            ),
          ),
        ),
      );

      // Check ClipRRect
      final clipFinder = find.byType(ClipRRect);
      expect(clipFinder, findsOneWidget);
      final ClipRRect clipRRect = tester.widget(clipFinder);
      expect(clipRRect.borderRadius, BorderRadius.circular(16.0));

      // Check BackdropFilter
      final filterFinder = find.byType(BackdropFilter);
      expect(filterFinder, findsOneWidget);
      final BackdropFilter backdropFilter = tester.widget(filterFinder);

      // Unfortunately we can't easily extract blurSigmaX/Y from ImageFilter in tests,
      // but we can verify it's a BackdropFilter.

      // Check Container properties (padding, border)
      final containerFinder = find.descendant(
        of: filterFinder,
        matching: find.byType(Container),
      );
      expect(containerFinder, findsOneWidget);
      final Container container = tester.widget(containerFinder);

      expect(container.padding, const EdgeInsets.all(16.0));

      final BoxDecoration decoration = container.decoration as BoxDecoration;
      expect(decoration.borderRadius, BorderRadius.circular(16.0));
      expect(decoration.color, AppColors.surface.withAlpha(180));

      // Default border is true, so it should have a border
      expect(decoration.border, isNotNull);
      final Border border = decoration.border as Border;
      expect(border.top.color, AppColors.primary.withAlpha(40));
      expect(border.top.width, 1.0);
    });

    testWidgets('applies custom parameters correctly', (WidgetTester tester) async {
      const customBorderRadius = 8.0;
      const customPadding = EdgeInsets.symmetric(horizontal: 20, vertical: 10);
      const customBlurSigma = 20.0;

      await tester.pumpWidget(
        const MaterialApp(
          home: Scaffold(
            body: GlassPanel(
              borderRadius: customBorderRadius,
              blurSigma: customBlurSigma,
              padding: customPadding,
              border: false,
              child: Text('Test'),
            ),
          ),
        ),
      );

      // Check ClipRRect
      final clipFinder = find.byType(ClipRRect);
      expect(clipFinder, findsOneWidget);
      final ClipRRect clipRRect = tester.widget(clipFinder);
      expect(clipRRect.borderRadius, BorderRadius.circular(customBorderRadius));

      // Check Container properties (padding, border)
      final filterFinder = find.byType(BackdropFilter);
      final containerFinder = find.descendant(
        of: filterFinder,
        matching: find.byType(Container),
      );
      expect(containerFinder, findsOneWidget);

      final Container container = tester.widget(containerFinder);

      expect(container.padding, customPadding);

      final BoxDecoration decoration = container.decoration as BoxDecoration;
      expect(decoration.borderRadius, BorderRadius.circular(customBorderRadius));
      expect(decoration.color, AppColors.surface.withAlpha(180));

      // border is false, so it should be null
      expect(decoration.border, isNull);
    });
  });
}
