enum BookingStatus { pending, accepted, rejected, completed }

class Booking {
  final String id;
  final String farmerName;
  final String machineName;
  final String location;
  BookingStatus status;

  Booking({
    required this.id,
    required this.farmerName,
    required this.machineName,
    required this.location,
    this.status = BookingStatus.pending,
  });
}
