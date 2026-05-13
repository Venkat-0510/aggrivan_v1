import 'package:flutter/material.dart';
import 'package:sellerapp/l10n/app_localizations.dart';
import '../../models/booking.dart';

class BillScreen extends StatelessWidget {
  final Booking booking;
  final int totalSeconds;

  const BillScreen({super.key, required this.booking, required this.totalSeconds});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    
    // Assume price per hour is 500
    double hours = totalSeconds / 3600;
    double totalCost = hours * 500;

    return Scaffold(
      appBar: AppBar(
        title: const Text('Invoice'),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Center(
              child: Icon(Icons.check_circle, size: 80, color: Colors.green),
            ),
            const SizedBox(height: 16),
            const Center(
              child: Text(
                'Work Completed!',
                style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
              ),
            ),
            const SizedBox(height: 40),
            _buildInfoRow(l10n.farmerName, booking.farmerName),
            _buildInfoRow('Machine', booking.machineName),
            _buildInfoRow(l10n.totalTime, _formatDuration(totalSeconds)),
            const Divider(height: 40),
            _buildInfoRow(l10n.totalCost, '₹${totalCost.toStringAsFixed(2)}', isBold: true),
            const Spacer(),
            ElevatedButton(
              onPressed: () {
                Navigator.popUntil(context, (route) => route.isFirst);
              },
              child: const Text('Back to Home'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildInfoRow(String label, String value, {bool isBold = false}) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 8),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Text(label, style: const TextStyle(fontSize: 16, color: Colors.grey)),
          Text(
            value,
            style: TextStyle(
              fontSize: 18,
              fontWeight: isBold ? FontWeight.bold : FontWeight.normal,
            ),
          ),
        ],
      ),
    );
  }

  String _formatDuration(int seconds) {
    int h = seconds ~/ 3600;
    int m = (seconds % 3600) ~/ 60;
    return '${h}h ${m}m';
  }
}
