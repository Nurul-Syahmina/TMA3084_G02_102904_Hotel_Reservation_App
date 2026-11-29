import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hotel_reservation_app/booking_form_page.dart';

void main() {
  Future<void> pumpForm(WidgetTester tester) async {
    await tester.binding.setSurfaceSize(const Size(800, 2400));
    await tester.pumpWidget(
      const MaterialApp(home: BookingFormPage()),
    );
    await tester.pumpAndSettle();
  }

  Finder field(String label) {
    return find.widgetWithText(TextFormField, label);
  }

  group('REQ-12: Booking validation', () {
    testWidgets('AC1: Empty form displays required errors', (tester) async {
      await pumpForm(tester);

      await tester.tap(find.text('Reserve'));
      await tester.pumpAndSettle();

      expect(find.text('Please enter your name'), findsOneWidget);
      expect(find.text('Please enter your phone number'), findsOneWidget);
      expect(find.text('Choose a check-in date'), findsOneWidget);
      expect(find.text('Please accept the hotel policy'), findsOneWidget);
    });

    testWidgets('AC2: Invalid phone displays error', (tester) async {
      await pumpForm(tester);

      await tester.enterText(field('Guest name'), 'Mina');
      await tester.enterText(field('Phone number'), '12345');
      await tester.tap(find.text('Reserve'));
      await tester.pumpAndSettle();

      expect(
        find.text('Use 10 or 11 digits, numbers only'),
        findsOneWidget,
      );
    });

    testWidgets('AC3: Short name displays error', (tester) async {
      await pumpForm(tester);

      await tester.enterText(field('Guest name'), 'Al');
      await tester.enterText(field('Phone number'), '1234567890');
      await tester.tap(find.text('Reserve'));
      await tester.pumpAndSettle();

      expect(
        find.text('Name must have at least 3 characters'),
        findsOneWidget,
      );
    });

    testWidgets('AC4: Valid booking navigates to room selection', (tester) async {
      await pumpForm(tester);

      await tester.enterText(field('Guest name'), 'Mina');
      await tester.enterText(field('Phone number'), '1234567890');

      await tester.tap(find.text('Choose check-in date'));
      await tester.pumpAndSettle();

      await tester.tap(find.text('OK'));
      await tester.pumpAndSettle();

      await tester.tap(find.text('I accept the hotel policy'));
      await tester.pumpAndSettle();

      await tester.tap(find.text('Reserve'));
      await tester.pumpAndSettle();

      expect(find.text('Choose Your Room'), findsOneWidget);
    });

    testWidgets('AC5: Name error disappears after valid input', (tester) async {
      await pumpForm(tester);

      await tester.enterText(field('Guest name'), 'Al');
      await tester.enterText(field('Phone number'), '1234567890');
      await tester.tap(find.text('Reserve'));
      await tester.pumpAndSettle();

      expect(
        find.text('Name must have at least 3 characters'),
        findsOneWidget,
      );

      await tester.enterText(field('Guest name'), 'Mina');
      await tester.pumpAndSettle();

      expect(
        find.text('Name must have at least 3 characters'),
        findsNothing,
      );
    });
  });
}