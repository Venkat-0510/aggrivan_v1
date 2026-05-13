import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../core/app_theme.dart';

class TransactionHistoryScreen extends StatelessWidget {
  const TransactionHistoryScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Transactions', style: TextStyle(fontWeight: FontWeight.bold)),
      ),
      body: ListView.builder(
        padding: const EdgeInsets.all(24),
        itemCount: 8,
        itemBuilder: (context, index) {
          final isCredit = index % 3 == 0;
          return Container(
            margin: const EdgeInsets.only(bottom: 16),
            padding: const EdgeInsets.all(16),
            decoration: BoxDecoration(
              color: Colors.white,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: Colors.grey.shade100),
            ),
            child: Row(
              children: [
                Container(
                  padding: const EdgeInsets.all(12),
                  decoration: BoxDecoration(
                    color: isCredit ? AppColors.success.withValues(alpha: 0.1) : Colors.red.withValues(alpha: 0.1),
                    shape: BoxShape.circle,
                  ),
                  child: Icon(
                    isCredit ? LucideIcons.arrowDownLeft : LucideIcons.arrowUpRight,
                    color: isCredit ? AppColors.success : Colors.red,
                    size: 20,
                  ),
                ),
                const SizedBox(width: 16),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(isCredit ? 'Refund Received' : 'Payment for #AGV-8829', style: const TextStyle(fontWeight: FontWeight.bold)),
                      const Text('15 Oct 2023 • 02:30 PM', style: TextStyle(color: AppColors.textGray, fontSize: 12)),
                    ],
                  ),
                ),
                Text(
                  isCredit ? '+₹450' : '-₹3,831',
                  style: TextStyle(fontWeight: FontWeight.bold, color: isCredit ? AppColors.success : AppColors.textDark, fontSize: 16),
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}
