import 'package:demoo/Utils/Color.dart';
import 'package:flutter/material.dart';

class SettingsPage extends StatelessWidget {
  const SettingsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.white,
      appBar: AppBar(
        title: const Text(
          'Settings',
          style: TextStyle(
            color: PUMAPrimaryColor,
            fontWeight: FontWeight.bold,
          ),
        ),
        backgroundColor: Colors.white,
        elevation: 0.5,
        automaticallyImplyLeading: false,
      ),
      body: ListView(
        padding: const EdgeInsets.symmetric(vertical: 8.0),
        children: <Widget>[
          // --- Account Settings Section ---
          const _SettingsSectionTitle(title: 'Account Settings'),
          _buildSettingsTile(
            context,
            icon: Icons.person_outline,
            title: 'Edit Profile',
            onTap: () => print('Navigate to Profile Editor'),
          ),
          _buildSettingsTile(
            context,
            icon: Icons.location_on_outlined,
            title: 'Shipping Addresses',
            onTap: () => print('Navigate to Addresses'),
          ),
          _buildSettingsTile(
            context,
            icon: Icons.credit_card_outlined,
            title: 'Payment Methods',
            onTap: () => print('Navigate to Payments'),
          ),
          _buildSettingsTile(
            context,
            icon: Icons.lock_outline,
            title: 'Security & Privacy',
            onTap: () => print('Navigate to Security'),
          ),
          const Divider(height: 1),

          // --- App Preferences Section ---
          const _SettingsSectionTitle(title: 'App Preferences'),
          _buildSettingsTile(
            context,
            icon: Icons.notifications_none,
            title: 'Notifications',
            onTap: () => print('Navigate to Notifications'),
          ),
          _buildSettingsTile(
            context,
            icon: Icons.language_outlined,
            title: 'Language',
            subtitle: 'English (US)',
            onTap: () => print('Navigate to Language selection'),
          ),
          _buildSettingsTile(
            context,
            icon: Icons.dark_mode_outlined,
            title: 'Theme',
            subtitle: 'System Default',
            onTap: () => print('Navigate to Theme selection'),
          ),
          const Divider(height: 1),

          // --- Support & Legal Section ---
          const _SettingsSectionTitle(title: 'Support & Legal'),
          _buildSettingsTile(
            context,
            icon: Icons.help_outline,
            title: 'Help Center',
            onTap: () => print('Navigate to Help Center'),
          ),
          _buildSettingsTile(
            context,
            icon: Icons.description_outlined,
            title: 'Terms & Conditions',
            onTap: () => print('Navigate to T&C'),
          ),

          // --- Logout Button ---
          const SizedBox(height: 20),
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 16.0),
            child: OutlinedButton.icon(
              icon: const Icon(Icons.logout, color: PUMASecondaryColor),
              label: const Text(
                'Log Out',
                style: TextStyle(
                  color: PUMASecondaryColor,
                  fontWeight: FontWeight.bold,
                ),
              ),
              onPressed: () => print('User Logged Out'),
              style: OutlinedButton.styleFrom(
                padding: const EdgeInsets.symmetric(vertical: 12),
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(8),
                ),
                side: const BorderSide(color: PUMASecondaryColor),
              ),
            ),
          ),
          const SizedBox(height: 20),
          const Center(
            child: Text(
              'Puma App v1.2.0',
              style: TextStyle(color: Colors.grey, fontSize: 12),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSettingsTile(
    BuildContext context, {
    required IconData icon,
    required String title,
    String? subtitle,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Icon(icon, color: PUMAPrimaryColor),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.w500)),
      subtitle: subtitle != null ? Text(subtitle) : null,
      trailing: const Icon(Icons.arrow_forward_ios, size: 16, color: Colors.grey),
      onTap: onTap,
    );
  }
}

class _SettingsSectionTitle extends StatelessWidget {
  final String title;
  const _SettingsSectionTitle({required this.title});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 16.0, top: 20.0, bottom: 8.0, right: 16.0),
      child: Text(
        title.toUpperCase(),
        style: TextStyle(
          color: PUMAPrimaryColor.withOpacity(0.6),
          fontWeight: FontWeight.bold,
          fontSize: 12,
        ),
      ),
    );
  }
}