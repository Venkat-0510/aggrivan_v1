import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:customer/generated/app_localizations.dart';
import '../../../providers/locale_provider.dart';

class ProfileScreen extends ConsumerWidget {
  const ProfileScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final l10n = AppLocalizations.of(context)!;
    final currentLocale = ref.watch(localeProvider);

    return Scaffold(
      appBar: AppBar(
        title: Text(l10n.profile),
      ),
      body: SingleChildScrollView(
        child: Column(
          children: [
            const SizedBox(height: 32),
            const CircleAvatar(
              radius: 50,
              child: Icon(Icons.person, size: 50),
            ),
            const SizedBox(height: 16),
            const Text(
              'Chethan S',
              style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold),
            ),
            const Text('+91 9876543210', style: TextStyle(color: Colors.grey)),
            const SizedBox(height: 32),
            _buildProfileTile(
              context,
              icon: Icons.language,
              title: l10n.selectLanguage,
              trailing: Text(
                _getLanguageName(currentLocale.languageCode),
                style: TextStyle(color: Theme.of(context).primaryColor, fontWeight: FontWeight.bold),
              ),
              onTap: () => _showLanguageDialog(context, ref),
            ),
            _buildProfileTile(
              context,
              icon: Icons.location_on_outlined,
              title: l10n.location,
              trailing: const Text('Mandya, KA'),
              onTap: () {},
            ),
            _buildProfileTile(
              context,
              icon: Icons.help_outline,
              title: 'Help & Support',
              onTap: () {},
            ),
            _buildProfileTile(
              context,
              icon: Icons.logout,
              title: 'Logout',
              titleColor: Colors.red,
              onTap: () {
                Navigator.of(context).popUntil((route) => route.isFirst);
              },
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildProfileTile(
    BuildContext context, {
    required IconData icon,
    required String title,
    Widget? trailing,
    VoidCallback? onTap,
    Color? titleColor,
  }) {
    return ListTile(
      leading: Icon(icon, color: titleColor ?? Colors.black87),
      title: Text(title, style: TextStyle(color: titleColor)),
      trailing: trailing ?? const Icon(Icons.chevron_right),
      onTap: onTap,
    );
  }

  String _getLanguageName(String code) {
    switch (code) {
      case 'kn': return 'ಕನ್ನಡ';
      case 'hi': return 'हिन्दी';
      case 'te': return 'తెలుగు';
      case 'ta': return 'தமிழ்';
      default: return 'English';
    }
  }

  void _showLanguageDialog(BuildContext context, WidgetRef ref) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Select Language'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            _langOption(context, ref, 'en', 'English'),
            _langOption(context, ref, 'kn', 'ಕನ್ನಡ'),
            _langOption(context, ref, 'hi', 'हिन्दी'),
            _langOption(context, ref, 'te', 'తెలుగు'),
            _langOption(context, ref, 'ta', 'தமிழ்'),
          ],
        ),
      ),
    );
  }

  Widget _langOption(BuildContext context, WidgetRef ref, String code, String name) {
    return ListTile(
      title: Text(name),
      onTap: () {
        ref.read(localeProvider.notifier).setLocale(Locale(code));
        Navigator.pop(context);
      },
    );
  }
}
