import 'package:flutter/material.dart';
import 'package:customer/generated/app_localizations.dart';

class BillScreen extends StatelessWidget {
  final int totalSeconds;
  final double ratePerHour;

  const BillScreen({
    super.key,
    required this.totalSeconds,
    required this.ratePerHour,
  });

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final hours = totalSeconds / 3600;
    final totalCost = hours * ratePerHour;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Booking Invoice'),
        automaticallyImplyLeading: false,
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            const Icon(Icons.check_circle, size: 80, color: Colors.green),
            const SizedBox(height: 24),
            const Text(
              'Work Completed Successfully!',
              style: TextStyle(fontSize: 22, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 40),
            _buildBillRow(l10n.totalTime, '${hours.toStringAsFixed(2)} hrs'),
            const Divider(height: 32),
            _buildBillRow('Rate per hour', '₹${ratePerHour.toStringAsFixed(2)}'),
            const Divider(height: 32),
            _buildBillRow(
              l10n.totalCost,
              '₹${totalCost.toStringAsFixed(2)}',
              isBold: true,
            ),
            const Spacer(),
            ElevatedButton(
              onPressed: () {
                Navigator.of(context).popUntil((route) => route.isFirst);
              },
              child: const Text('Back to Home'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildBillRow(String label, String value, {bool isBold = false}) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: TextStyle(
            fontSize: 18,
            fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
          ),
        ),
        Text(
          value,
          style: TextStyle(
            fontSize: 18,
            fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
            color: isBold ? Colors.green.shade700 : Colors.black,
          ),
        ),
      ],
    );
  }
}
