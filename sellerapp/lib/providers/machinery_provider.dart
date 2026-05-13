import 'package:flutter/material.dart';
import '../models/machinery.dart';

class MachineryProvider with ChangeNotifier {
  final List<Machinery> _machineryList = [
    Machinery(
      id: '1',
      name: 'John Deere Tractor',
      type: 'Tractor',
      pricePerHour: 500,
      location: 'Hassan, Karnataka',
      contactNumber: '9876543210',
    ),
  ];

  List<Machinery> get machineryList => [..._machineryList];

  void addMachinery(Machinery machinery) {
    _machineryList.add(machinery);
    notifyListeners();
  }
}
