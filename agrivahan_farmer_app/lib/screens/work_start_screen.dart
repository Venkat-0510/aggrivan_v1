import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../core/app_theme.dart';

class WorkStartScreen extends StatelessWidget {
  const WorkStartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Confirm Arrival', style: TextStyle(fontWeight: FontWeight.bold)),
      ),
      body: Padding(
        padding: const EdgeInsets.all(24.0),
        child: Column(
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.05),
                borderRadius: BorderRadius.circular(24),
              ),
              child: const Column(
                children: [
                  Icon(LucideIcons.truck, size: 48, color: AppColors.primary),
                  SizedBox(height: 16),
                  Text(
                    'Machine Arrived!',
                    style: TextStyle(fontWeight: FontWeight.bold, fontSize: 20),
                  ),
                  SizedBox(height: 8),
                  Text(
                    'Please share the OTP with the provider to start the work timer.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: AppColors.textGray),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 60),
            const Text(
              'Your Start OTP',
              style: TextStyle(color: AppColors.textGray, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            const Text(
              '8 8 2 9',
              style: TextStyle(fontSize: 48, fontWeight: FontWeight.bold, letterSpacing: 10, color: AppColors.primary),
            ),
            const Spacer(),
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                border: Border.all(color: Colors.grey.shade200),
                borderRadius: BorderRadius.circular(16),
              ),
              child: const Row(
                children: [
                  CircleAvatar(radius: 20, backgroundImage: NetworkImage('https://i.pravatar.cc/100?u=1')),
                  SizedBox(width: 12),
                  Expanded(
                    child: Text('Ramesh Kumar is waiting for the code', style: TextStyle(fontWeight: FontWeight.w500)),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 24),
            ElevatedButton(
              onPressed: () => Navigator.pushNamed(context, '/work-progress'),
              child: const Text('Start Work Timer'),
            ),
            const SizedBox(height: 40),
          ],
        ),
      ),
    );
  }
}
