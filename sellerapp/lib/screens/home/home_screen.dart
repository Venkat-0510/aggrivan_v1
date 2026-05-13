import 'package:flutter/material.dart';
import 'package:sellerapp/l10n/app_localizations.dart';
import '../machinery/add_machinery_screen.dart';
import '../products/add_product_screen.dart';
import '../bookings/booking_list_screen.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.appTitle),
        actions: [
          IconButton(
            icon: const Icon(Icons.notifications),
            onPressed: () {},
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const WelcomeSection(),
            const SizedBox(height: 30),
            GridView.count(
              crossAxisCount: 2,
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              mainAxisSpacing: 20,
              crossAxisSpacing: 20,
              children: [
                DashboardCard(
                  title: l10n.addMachinery,
                  icon: Icons.add_circle_outline,
                  color: Colors.green,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const AddMachineryScreen()),
                    );
                  },
                ),
                DashboardCard(
                  title: l10n.addProduct,
                  icon: Icons.add_shopping_cart,
                  color: Colors.orange,
                  onTap: () {
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const AddProductScreen()),
                    );
                  },
                ),
                DashboardCard(
                  title: l10n.bookingRequests,
                  icon: Icons.assignment,
                  color: Colors.blue,
                  onTap: () {
                    // Navigate to Bookings tab (index 1 in MainScreen)
                    // Or just push the screen
                    Navigator.push(
                      context,
                      MaterialPageRoute(builder: (context) => const BookingListScreen()),
                    );
                  },
                ),
                DashboardCard(
                  title: l10n.myEarnings,
                  icon: Icons.account_balance_wallet,
                  color: Colors.purple,
                  onTap: () {
                    _showEarningsDialog(context);
                  },
                ),
              ],
            ),
            const SizedBox(height: 30),
            const QuickStatsSection(),
          ],
        ),
      ),
    );
  }

  void _showEarningsDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('My Earnings'),
        content: const Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              title: Text('Today'),
              trailing: Text('₹1,200', style: TextStyle(fontWeight: FontWeight.bold)),
            ),
            ListTile(
              title: Text('This Week'),
              trailing: Text('₹8,500', style: TextStyle(fontWeight: FontWeight.bold)),
            ),
            ListTile(
              title: Text('This Month'),
              trailing: Text('₹32,000', style: TextStyle(fontWeight: FontWeight.bold)),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('Close'),
          ),
        ],
      ),
    );
  }
}

class WelcomeSection extends StatelessWidget {
  const WelcomeSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'Namaste,',
          style: TextStyle(fontSize: 18, color: Colors.grey[700]),
        ),
        const Text(
          'Suresh Gowda',
          style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}

class DashboardCard extends StatelessWidget {
  final String title;
  final IconData icon;
  final Color color;
  final VoidCallback onTap;

  const DashboardCard({
    super.key,
    required this.title,
    required this.icon,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(20),
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Container(
                padding: const EdgeInsets.all(12),
                decoration: BoxDecoration(
                  color: color.withValues(alpha: 0.1),
                  shape: BoxShape.circle,
                ),
                child: Icon(icon, size: 40, color: color),
              ),
              const SizedBox(height: 12),
              Text(
                title,
                textAlign: TextAlign.center,
                style: const TextStyle(
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}

class QuickStatsSection extends StatelessWidget {
  const QuickStatsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Card(
      color: Theme.of(context).primaryColor,
      child: Padding(
        padding: const EdgeInsets.all(20.0),
        child: Column(
          children: [
            const Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Text(
                  'Quick Overview',
                  style: TextStyle(color: Colors.white, fontSize: 18, fontWeight: FontWeight.bold),
                ),
                Icon(Icons.trending_up, color: Colors.white),
              ],
            ),
            const SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                _buildStatItem('Active Bookings', '3'),
                Container(width: 1, height: 40, color: Colors.white24),
                _buildStatItem('My Products', '12'),
                Container(width: 1, height: 40, color: Colors.white24),
                _buildStatItem('Total Rating', '4.8'),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildStatItem(String label, String value) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(color: Colors.white, fontSize: 24, fontWeight: FontWeight.bold),
        ),
        Text(
          label,
          style: const TextStyle(color: Colors.white70, fontSize: 12),
        ),
      ],
    );
  }
}
