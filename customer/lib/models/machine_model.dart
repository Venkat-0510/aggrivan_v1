class Machine {
  final String id;
  final String name;
  final double pricePerHour;
  final String location;
  final String imageUrl;
  final String sellerName;
  final String sellerPhone;
  final String description;

  Machine({
    required this.id,
    required this.name,
    required this.pricePerHour,
    required this.location,
    required this.imageUrl,
    required this.sellerName,
    required this.sellerPhone,
    required this.description,
  });
}

final mockMachines = [
  Machine(
    id: '1',
    name: 'Premium John Deere Tractor',
    pricePerHour: 500.0,
    location: 'Mandya, Karnataka',
    imageUrl: 'assets/images/tractor.png',
    sellerName: 'Ramesh Gowda',
    sellerPhone: '9876543210',
    description: 'High performance tractor suitable for all types of agricultural land. Well maintained and recently serviced.',
  ),
  Machine(
    id: '2',
    name: 'Modern Rice Harvester',
    pricePerHour: 1200.0,
    location: 'Hassan, Karnataka',
    imageUrl: 'assets/images/harvester.png',
    sellerName: 'Suresh Patil',
    sellerPhone: '9876543211',
    description: 'Efficient rice harvester. Reduces labor cost significantly. Available for daily and weekly rentals.',
  ),
];

