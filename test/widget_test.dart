
import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:resort_booking_app/main.dart';

void main() {
  testWidgets('Booking screen has a title and a book now button', (WidgetTester tester) async {
    // Build our app and trigger a frame.
    await tester.pumpWidget(MyApp());

    // Verify that our app has a title.
    expect(find.text('Book a Room'), findsOneWidget);
    expect(find.text('Book Now'), findsOneWidget);
  });
}
