import 'package:flutter/material.dart';
import '../core/app_theme.dart';

class LocationPermissionScreen extends StatelessWidget {
  const LocationPermissionScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Padding(
        padding: const EdgeInsets.all(32.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Spacer(),
            Container(
              padding: const EdgeInsets.all(40),
              decoration: BoxDecoration(
                color: AppColors.primary.withValues(alpha: 0.1),
                shape: BoxShape.circle,
              ),
              child: const Icon(Icons.location_on, size: 80, color: AppColors.primary),
            ),
            const SizedBox(height: 40),
            const Text(
              'Location Access',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 16),
            const Text(
              'Allow Agrivaan to access your location to show available machinery and stores near you.',
              textAlign: TextAlign.center,
              style: TextStyle(color: AppColors.textGray, fontSize: 16),
            ),
            const Spacer(),
            ElevatedButton(
              onPressed: () {
                Navigator.pushReplacementNamed(context, '/home');
              },
              child: const Text('Allow Permission'),
            ),
            const SizedBox(height: 16),
            TextButton(
              onPressed: () {
                Navigator.pushReplacementNamed(context, '/home');
              },
              child: const Text('Maybe Later', style: TextStyle(color: AppColors.textGray)),
            ),
            const SizedBox(height: 20),
          ],
        ),
      ),
    );
  }
}
