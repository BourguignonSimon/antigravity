import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:anitgravity_app/src/ui/theme/dawn_patrol_theme.dart';

void main() {
  group('DawnPatrolColors', () {
    test('surface is pure black', () {
      expect(DawnPatrolColors.surface, const Color(0xFF000000));
    });

    test('primary is Midnight Electric', () {
      expect(DawnPatrolColors.primary, const Color(0xFF00B4D8));
    });

    test('secondary is Arctic Ice', () {
      expect(DawnPatrolColors.secondary, const Color(0xFF90E0EF));
    });

    test('success is Aurora Cyan', () {
      expect(DawnPatrolColors.success, const Color(0xFF00F5D4));
    });

    test('warning is Solar Dust', () {
      expect(DawnPatrolColors.warning, const Color(0xFFFFEEAD));
    });

    test('error is Soft Alert Red', () {
      expect(DawnPatrolColors.error, const Color(0xFFFF6B6B));
    });

    test('podBackground is Deep Navy', () {
      expect(DawnPatrolColors.podBackground, const Color(0xFF0A1628));
    });
  });

  group('DawnPatrolTheme', () {
    // Theme instantiation triggers google_fonts async loading.
    // Use testWidgets to properly handle the async context.
    testWidgets('darkTheme renders with correct colors', (tester) async {
      await tester.pumpWidget(
        MaterialApp(
          theme: DawnPatrolTheme.darkTheme,
          home: const Scaffold(
            body: Text('Test'),
          ),
        ),
      );

      final materialApp = tester.widget<MaterialApp>(find.byType(MaterialApp));
      expect(materialApp.theme!.brightness, Brightness.dark);
      expect(materialApp.theme!.useMaterial3, isTrue);
      expect(materialApp.theme!.scaffoldBackgroundColor, DawnPatrolColors.surface);
      expect(materialApp.theme!.colorScheme.primary, DawnPatrolColors.primary);
    });
  });
}
