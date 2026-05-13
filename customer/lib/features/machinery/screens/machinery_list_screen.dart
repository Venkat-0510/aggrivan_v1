import 'package:flutter/material.dart';
import 'package:customer/generated/app_localizations.dart';
import '../../../models/machine_model.dart';
import 'machine_details_screen.dart';
import '../../../widgets/app_image.dart';

class MachineryListScreen extends StatelessWidget {
  const MachineryListScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.machineries),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: mockMachines.length,
        itemBuilder: (context, index) {
          final machine = mockMachines[index];
          return _buildMachineCard(context, machine, l10n);
        },
      ),
    );
  }

  Widget _buildMachineCard(BuildContext context, Machine machine, AppLocalizations l10n) {
    return Card(
      margin: const EdgeInsets.only(bottom: 16),
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        onTap: () {
          Navigator.of(context).push(
            MaterialPageRoute(
              builder: (_) => MachineDetailsScreen(machine: machine),
            ),
          );
        },
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            AppImage(
              path: machine.imageUrl,
              height: 180,
              width: double.infinity,
            ),
            Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        machine.name,
                        style: const TextStyle(
                          fontSize: 18,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        '₹${machine.pricePerHour}/${l10n.perHour}',
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.bold,
                          color: Theme.of(context).primaryColor,
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      const Icon(Icons.location_on, size: 16, color: Colors.grey),
                      const SizedBox(width: 4),
                      Text(
                        machine.location,
                        style: const TextStyle(color: Colors.grey),
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
