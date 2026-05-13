import 'package:flutter/material.dart';
import 'package:lucide_icons/lucide_icons.dart';
import '../core/app_theme.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _darkMode = false;
  bool _pushNotifications = true;
  bool _emailUpdates = false;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Settings', style: TextStyle(fontWeight: FontWeight.bold)),
      ),
      body: ListView(
        padding: const EdgeInsets.all(24),
        children: [
          _buildSectionHeader('Preference'),
          _buildSwitchTile('Dark Mode', LucideIcons.moon, _darkMode, (v) => setState(() => _darkMode = v)),
          _buildTile('Language', LucideIcons.languages, trailing: 'English'),
          const SizedBox(height: 32),
          _buildSectionHeader('Notifications'),
          _buildSwitchTile('Push Notifications', LucideIcons.bell, _pushNotifications, (v) => setState(() => _pushNotifications = v)),
          _buildSwitchTile('Email Updates', LucideIcons.mail, _emailUpdates, (v) => setState(() => _emailUpdates = v)),
          const SizedBox(height: 32),
          _buildSectionHeader('Security & Privacy'),
          _buildTile('Change Phone Number', LucideIcons.phone),
          _buildTile('Privacy Settings', LucideIcons.shield),
          _buildTile('Delete Account', LucideIcons.trash2, color: Colors.red),
          const SizedBox(height: 32),
          _buildSectionHeader('About'),
          _buildTile('Terms and Conditions', LucideIcons.fileText),
          _buildTile('Version', LucideIcons.info, trailing: '1.0.0'),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(bottom: 16.0),
      child: Text(title, style: const TextStyle(fontWeight: FontWeight.bold, color: AppColors.textGray, fontSize: 12, letterSpacing: 1)),
    );
  }

  Widget _buildSwitchTile(String title, IconData icon, bool value, Function(bool) onChanged) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Icon(icon, color: AppColors.textDark, size: 22),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
      trailing: Switch(
        value: value,
        onChanged: onChanged,
        activeThumbColor: AppColors.primary,
      ),
    );
  }

  Widget _buildTile(String title, IconData icon, {String? trailing, Color? color}) {
    return ListTile(
      contentPadding: EdgeInsets.zero,
      leading: Icon(icon, color: color ?? AppColors.textDark, size: 22),
      title: Text(title, style: TextStyle(fontWeight: FontWeight.w500, color: color)),
      trailing: trailing != null 
        ? Text(trailing, style: const TextStyle(color: AppColors.textGray))
        : const Icon(Icons.chevron_right, size: 20),
      onTap: () {},
    );
  }
}
