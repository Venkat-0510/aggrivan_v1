import 'package:flutter/material.dart';
import 'package:sellerapp/l10n/app_localizations.dart';
import 'package:provider/provider.dart';
import '../../providers/machinery_provider.dart';
import '../../models/machinery.dart';

class AddMachineryScreen extends StatefulWidget {
  const AddMachineryScreen({super.key});

  @override
  State<AddMachineryScreen> createState() => _AddMachineryScreenState();
}

class _AddMachineryScreenState extends State<AddMachineryScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _priceController = TextEditingController();
  final _locationController = TextEditingController();
  final _contactController = TextEditingController();
  String _selectedType = 'Tractor';

  final List<String> _machineTypes = [
    'Tractor',
    'Cultivator',
    'Harvester',
    'Sprayer',
  ];

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.addMachinery)),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24.0),
        child: Form(
          key: _formKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              TextFormField(
                controller: _nameController,
                decoration: InputDecoration(
                  labelText: l10n.machineName,
                  prefixIcon: const Icon(Icons.settings_input_component),
                ),
                validator: (value) =>
                    value!.isEmpty ? 'Please enter machine name' : null,
              ),
              const SizedBox(height: 20),
              DropdownButtonFormField<String>(
                initialValue: _selectedType,
                decoration: InputDecoration(
                  labelText: l10n.machineType,
                  prefixIcon: const Icon(Icons.category),
                ),
                items: _machineTypes.map((type) {
                  return DropdownMenuItem(value: type, child: Text(type));
                }).toList(),
                onChanged: (value) {
                  setState(() {
                    _selectedType = value!;
                  });
                },
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: _priceController,
                keyboardType: TextInputType.number,
                decoration: InputDecoration(
                  labelText: l10n.pricePerHour,
                  prefixIcon: const Icon(Icons.currency_rupee),
                ),
                validator: (value) =>
                    value!.isEmpty ? 'Please enter price' : null,
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: _locationController,
                decoration: InputDecoration(
                  labelText: l10n.location,
                  prefixIcon: const Icon(Icons.location_on),
                ),
                validator: (value) =>
                    value!.isEmpty ? 'Please enter location' : null,
              ),
              const SizedBox(height: 20),
              TextFormField(
                controller: _contactController,
                keyboardType: TextInputType.phone,
                decoration: InputDecoration(
                  labelText: l10n.contactNumber,
                  prefixIcon: const Icon(Icons.phone),
                ),
                validator: (value) =>
                    value!.isEmpty ? 'Please enter contact number' : null,
              ),
              const SizedBox(height: 30),
              _buildImagePicker(context),
              const SizedBox(height: 40),
              ElevatedButton(
                onPressed: () {
                  if (_formKey.currentState!.validate()) {
                    final machinery = Machinery(
                      id: DateTime.now().toString(),
                      name: _nameController.text,
                      type: _selectedType,
                      pricePerHour: double.parse(_priceController.text),
                      location: _locationController.text,
                      contactNumber: _contactController.text,
                    );
                    Provider.of<MachineryProvider>(
                      context,
                      listen: false,
                    ).addMachinery(machinery);
                    Navigator.pop(context);
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(
                        content: Text('Machinery added successfully'),
                      ),
                    );
                  }
                },
                child: Text(l10n.submit),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildImagePicker(BuildContext context) {
    return InkWell(
      onTap: () {
        // UI only image picker simulation
        ScaffoldMessenger.of(context).showSnackBar(
          const SnackBar(content: Text('Image picker opened (UI only)')),
        );
      },
      child: Container(
        height: 150,
        width: double.infinity,
        decoration: BoxDecoration(
          color: Colors.grey[200],
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: Colors.grey[400]!,
            style: BorderStyle.solid,
          ),
        ),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.add_a_photo, size: 50, color: Colors.grey.shade600),
            const SizedBox(height: 10),
            Text(
              'Upload Machine Image',
              style: TextStyle(color: Colors.grey.shade600),
            ),
          ],
        ),
      ),
    );
  }
}
