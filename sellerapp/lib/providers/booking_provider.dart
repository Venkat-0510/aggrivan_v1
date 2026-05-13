import 'package:flutter/material.dart';
import '../models/booking.dart';

class BookingProvider with ChangeNotifier {
  final List<Booking> _bookings = [
    Booking(
      id: '1',
      farmerName: 'Ramesh Kumar',
      machineName: 'Tractor',
      location: 'Mysuru',
    ),
    Booking(
      id: '2',
      farmerName: 'Suresh Gowda',
      machineName: 'Cultivator',
      location: 'Mandya',
    ),
  ];

  List<Booking> get bookings => [..._bookings];

  void updateStatus(String id, BookingStatus status) {
    final index = _bookings.indexWhere((b) => b.id == id);
    if (index != -1) {
      _bookings[index].status = status;
      notifyListeners();
    }
  }
}
