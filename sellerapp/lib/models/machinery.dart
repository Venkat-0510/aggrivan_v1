class Machinery {
  final String id;
  final String name;
  final String type;
  final double pricePerHour;
  final String location;
  final String contactNumber;
  final String? imageUrl;

  Machinery({
    required this.id,
    required this.name,
    required this.type,
    required this.pricePerHour,
    required this.location,
    required this.contactNumber,
    this.imageUrl,
  });
}
