import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../core/app_theme.dart';

class BookingFormScreen extends StatefulWidget {
  const BookingFormScreen({super.key});

  @override
  State<BookingFormScreen> createState() => _BookingFormScreenState();
}

class _BookingFormScreenState extends State<BookingFormScreen> {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Booking Details', style: TextStyle(fontWeight: FontWeight.bold)),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(24),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Progress Indicator
            Row(
              children: [
                _buildStep(1, 'Details', true),
                _buildDivider(true),
                _buildStep(2, 'Summary', false),
                _buildDivider(false),
                _buildStep(3, 'Payment', false),
              ],
            ),
            const SizedBox(height: 40),
            const Text('Area to be Worked (Acres)', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            _buildTextField('Enter acreage (e.g. 2.5)', LucideIcons.layers),
            const SizedBox(height: 24),
            const Text('Preferred Date', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            _buildValueBox('Select Date', LucideIcons.calendar),
            const SizedBox(height: 24),
            const Text('Start Time', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            _buildValueBox('Select Time', LucideIcons.clock),
            const SizedBox(height: 24),
            const Text('Work Location', style: TextStyle(fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),
            _buildTextField('Enter complete field address', LucideIcons.mapPin, maxLines: 3),
            const SizedBox(height: 40),
            ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, '/payment-summary'),
              child: const Text('Confirm & Next'),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStep(int number, String label, bool isActive) {
    return Column(
      children: [
        CircleAvatar(
          radius: 14,
          backgroundColor: isActive ? AppColors.primary : Colors.grey.shade300,
          child: Text(number.toString(), style: const TextStyle(color: Colors.white, fontSize: 12)),
        ),
        const SizedBox(height: 4),
        Text(label, style: TextStyle(fontSize: 10, color: isActive ? AppColors.primary : AppColors.textGray)),
      ],
    );
  }

  Widget _buildDivider(bool isActive) {
    return Expanded(
      child: Container(
        height: 2,
        margin: const EdgeInsets.only(bottom: 16),
        color: isActive ? AppColors.primary : Colors.grey.shade300,
      ),
    );
  }

  Widget _buildTextField(String hint, IconData icon, {int maxLines = 1}) {
    return TextField(
      maxLines: maxLines,
      decoration: InputDecoration(
        hintText: hint,
        prefixIcon: Icon(icon, size: 20),
        border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide(color: Colors.grey.shade200)),
        enabledBorder: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide(color: Colors.grey.shade200)),
      ),
    );
  }

  Widget _buildValueBox(String text, IconData icon) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
      decoration: BoxDecoration(
        border: Border.all(color: Colors.grey.shade200),
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          Icon(icon, size: 20, color: AppColors.textGray),
          const SizedBox(width: 12),
          Text(text, style: const TextStyle(color: AppColors.textGray)),
          const Spacer(),
          const Icon(Icons.arrow_drop_down, color: AppColors.textGray),
        ],
      ),
    );
  }
}
