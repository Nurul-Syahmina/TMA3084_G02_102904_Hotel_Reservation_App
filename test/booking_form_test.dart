import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hotel_reservation_app/booking_form_page.dart';
import 'package:hotel_reservation_app/room_type.dart';

Future<void> pumpForm(WidgetTester tester) async {
  tester.view.physicalSize = const Size(800, 2400);
  tester.view.devicePixelRatio = 1.0;
  addTearDown(tester.view.reset);
  await tester.pumpWidget(const MaterialApp(home: BookingFormPage()));
}
 
Finder field(String label) => find.widgetWithText(TextFormField, label);
 
void main() {
  testWidgets('AC1: empty form shows an error for every required field',
      (tester) async {
    await pumpForm(tester);
 
    await tester.tap(find.text('Reserve'));
    await tester.pump();
 
    expect(find.text('Please enter your name'), findsOneWidget);
    expect(find.text('Please enter your phone number'), findsOneWidget);
    expect(find.text('Choose a check-in date'), findsOneWidget);
    expect(find.text('Please accept the hotel policy'), findsOneWidget);
  });

  testWidgets('AC2: phone number with fewer than 10 digits is rejected',
      (tester) async {
    await pumpForm(tester);
  
    await tester.enterText(field('Phone number'), '12345');
    await tester.tap(find.text('Reserve'));
    await tester.pump();
  
    expect(find.text('Use 10 or 11 digits, numbers only'), findsOneWidget);
  });

  testWidgets('AC3: name shorter than 3 characters is rejected',
    (tester) async {
    await pumpForm(tester);
  
    await tester.enterText(field('Guest name'), 'Al');
    await tester.tap(find.text('Reserve'));
    await tester.pump();
  
    expect(find.text('Name must have at least 3 characters'), findsOneWidget);
  });

    testWidgets('guest slider updates the guest count', (tester) async {
      await pumpForm(tester);

      final slider = find.byType(Slider);
      final sliderRect = tester.getRect(slider);

      await tester.tapAt(
        Offset(sliderRect.left + sliderRect.width * 0.8, sliderRect.center.dy),
      );
      await tester.pump();

      expect(find.text('Guests: 5'), findsOneWidget);
    });

    testWidgets('room preference can be changed to Family', (tester) async {
      await pumpForm(tester);

      await tester.tap(find.text('Family'));
      await tester.pump();

      expect(
        tester.widget<SegmentedButton<RoomPreference>>(
          find.byType(SegmentedButton<RoomPreference>),
        ).selected,
        {RoomPreference.family},
      );
    });

    testWidgets('breakfast switch can be enabled', (tester) async {
      await pumpForm(tester);

      final breakfastSwitch = find.byType(SwitchListTile);
      await tester.tap(breakfastSwitch);
      await tester.pump();

      expect(
        tester.widget<SwitchListTile>(breakfastSwitch).value,
        true,
      );
    });

    testWidgets('valid booking navigates to the room list', (tester) async {
      await pumpForm(tester);

      await tester.enterText(field('Guest name'), 'Mina');
      await tester.enterText(field('Phone number'), '1234567890');

      await tester.tap(find.text('Choose check-in date'));
      await tester.pumpAndSettle();

      await tester.tap(find.text('OK'));
      await tester.pumpAndSettle();

      await tester.tap(find.text('I accept the hotel policy'));
      await tester.pump();

      await tester.tap(find.text('Reserve'));
      await tester.pumpAndSettle();

      expect(find.text('Choose Your Room'), findsOneWidget);
    });
}
