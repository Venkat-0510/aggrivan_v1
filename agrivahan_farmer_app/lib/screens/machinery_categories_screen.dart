import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../core/app_theme.dart';

class MachineryCategoriesScreen extends StatelessWidget {
  const MachineryCategoriesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final categories = [
      {'title': 'Tractors', 'icon': LucideIcons.truck, 'items': '12 Providers'},
      {'title': 'Harvesters', 'icon': LucideIcons.box, 'items': '5 Providers'},
      {'title': 'Ploughs', 'icon': LucideIcons.box, 'items': '8 Providers'},
      {'title': 'Seeding', 'icon': LucideIcons.leaf, 'items': '10 Providers'},
      {'title': 'Sprayers', 'icon': LucideIcons.droplets, 'items': '4 Providers'},
      {'title': 'Cultivators', 'icon': LucideIcons.settings, 'items': '7 Providers'},
    ];

    return Scaffold(
      appBar: AppBar(
        title: const Text('Machinery Categories', style: TextStyle(fontWeight: FontWeight.bold)),
      ),
      body: GridView.builder(
        padding: const EdgeInsets.all(24),
        itemCount: categories.length,
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          crossAxisSpacing: 16,
          mainAxisSpacing: 16,
          childAspectRatio: 0.85,
        ),
        itemBuilder: (context, index) {
          final cat = categories[index];
          return InkWell(
            onTap: () => Navigator.pushNamed(context, '/machinery-list'),
            child: Container(
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(24),
                boxShadow: [
                  BoxShadow(color: Colors.black.withValues(alpha: 0.05), blurRadius: 10, offset: const Offset(0, 4)),
                ],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: const EdgeInsets.all(16),
                    decoration: BoxDecoration(
                      color: AppColors.primary.withValues(alpha: 0.1),
                      shape: BoxShape.circle,
                    ),
                    child: Icon(cat['icon'] as IconData, color: AppColors.primary, size: 32),
                  ),
                  const SizedBox(height: 12),
                  Text(cat['title'] as String, style: const TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                  const SizedBox(height: 4),
                  Text(cat['items'] as String, style: const TextStyle(color: AppColors.textGray, fontSize: 12)),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
