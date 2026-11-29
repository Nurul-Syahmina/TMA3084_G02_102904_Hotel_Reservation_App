
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:hotel_reservation_app/room_list_page.dart';
import 'package:hotel_reservation_app/room_type.dart';

Future<void> pumpRooms(WidgetTester tester) async {
  await tester.pumpWidget(
    MaterialApp(
      home: RoomListPage(
        preferred: RoomPreference.family,
        guests: 4,
        checkIn: '28 Nov 2026',
      ),
    ),
  );

  await tester.pumpAndSettle();
}

void main() {
  testWidgets('preferred room is expanded initially', (tester) async {
    await pumpRooms(tester);

    expect(
      find.text('Four guests, two beds, living area. RM 260 per night.'),
      findsOneWidget,
    );
  });

  testWidgets('tapping another room opens its description', (tester) async {
    await pumpRooms(tester);

    await tester.tap(find.text('Single Room'));
    await tester.pumpAndSettle();

    expect(
      find.text('One guest, one single bed. RM 140 per night.').hitTestable(),
      findsOneWidget,
    );

    expect(
      find.text('Four guests, two beds, living area. RM 260 per night.').hitTestable(),
      findsNothing,
    );
  });
}
