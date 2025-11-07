
import 'package:flutter/material.dart';

class Room {
  final String type;
  final int capacity;
  final List<DateTimeRange> bookings;

  Room({required this.type, required this.capacity, required this.bookings});
}

class AvailabilityService {
  final List<Room> _rooms = [
    Room(
      type: 'Single',
      capacity: 1,
      bookings: [
        DateTimeRange(start: DateTime(2025, 12, 10), end: DateTime(2025, 12, 15)),
        DateTimeRange(start: DateTime(2025, 12, 20), end: DateTime(2025, 12, 25)),
      ],
    ),
    Room(
      type: 'Double',
      capacity: 2,
      bookings: [
        DateTimeRange(start: DateTime(2025, 12, 5), end: DateTime(2025, 12, 10)),
      ],
    ),
    Room(
      type: 'Suite',
      capacity: 4,
      bookings: [],
    ),
  ];

  bool isRoomAvailable(String roomType, DateTime checkIn, DateTime checkOut, int guests) {
    final matchingRooms = _rooms.where((r) => r.type == roomType);
    if (matchingRooms.isEmpty) {
      return false;
    }
    final room = matchingRooms.first;
    if (guests > room.capacity) {
      return false;
    }

    final requestedBooking = DateTimeRange(start: checkIn, end: checkOut);

    for (final booking in room.bookings) {
      if (requestedBooking.start.isBefore(booking.end) && requestedBooking.end.isAfter(booking.start)) {
        return false; // Overlap found
      }
    }

    return true; // No overlaps, room is available
  }
}
