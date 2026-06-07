import 'package:flutter/material.dart';
import 'package:listify/core/routes/app_routes.dart';
import 'package:listify/features/settings/widgets/settings_section_title.dart';
import 'package:listify/features/settings/widgets/settings_tile.dart';
import 'package:listify/features/settings/widgets/theme_switch_tile.dart';

class SettingsScreen extends StatelessWidget {
  const SettingsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return
    

      SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'Settings',
                style: Theme.of(context).textTheme.headlineMedium,
              ),

              const SizedBox(height: 4),

              Text(
                'Manage your preferences and app data.',
                style: Theme.of(context).textTheme.bodyMedium,
              ),

              const SizedBox(height: 32),

              // Appearance Section
              SettingsSectionTitle(title: 'Appearance'),

              const SizedBox(height: 12),

              Card(child: ThemeSwitchTile(value: false, onChanged: (value) {})),

              const SizedBox(height: 24),

              // Information Section
              SettingsSectionTitle(title: 'Information'),

              const SizedBox(height: 12),

              Column(
                children: [
               SettingsTile(
  icon: Icons.person_outline,
  title: 'Personal Information',
  onTap: () {
    AppRoutes.goToProfile(
      context,
      isFirstSetup: false,
    );
  },
),

                  SettingsTile(
                    icon: Icons.help_outline,
                    title: 'Help',
                    onTap: () {},
                  ),

                  SettingsTile(
                    icon: Icons.business_outlined,
                    title: 'About Us',
                    onTap: () {},
                  ),

                  const SettingsTile(
                    icon: Icons.system_update_alt_outlined,
                    title: 'App Version',
                    trailingText: 'v2.4.0',
                  ),

                  SettingsTile(
                    icon: Icons.star_outline,
                    title: 'Credits',
                    onTap: () {},
                  ),
                ],
              ),
            ],
          ),
        ),
      
    );
  }
}
