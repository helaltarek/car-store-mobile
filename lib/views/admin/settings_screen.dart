import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../utils/constants.dart';
import '../../utils/locale_controller.dart';
import '../../utils/themes/theme_controller.dart';
import '../../widgets/Custom_AppBar.dart';
import '../../widgets/custom_button.dart';
import '../../utils/strings.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> {
  bool _notificationsEnabled = true;
  bool _emailUpdates = true;
  bool _autoBackup = false;
  late String _themeMode;
  late String _language;

  @override
  void initState() {
    super.initState();
    final themeController =
        Provider.of<ThemeController>(context, listen: false);
    final localeController =
        Provider.of<LocaleController>(context, listen: false);
    _themeMode = _getThemeModeKey(themeController.themeMode);
    _language = _getLanguageKey(localeController.locale);
  }

  String _getLanguageKey(Locale locale) {
    switch (locale.languageCode) {
      case 'ar':
        return 'ar';
      case 'en':
        return 'en';
      default:
        return 'en';
    }
  }

  String _getThemeModeKey(ThemeMode mode) {
    switch (mode) {
      case ThemeMode.light:
        return 'light';
      case ThemeMode.dark:
        return 'dark';
      case ThemeMode.system:
        return 'system';
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: const CustomAppBar(
        title: 'Setting',
        showBack: true,
      ),
      // AppBar(
      //   title: Text(
      //     'Settings',
      //     style: Theme.of(context).textTheme.titleLarge?.copyWith(
      //           fontWeight: FontWeight.w700,
      //           color: AppColors.primaryDark,
      //         ),
      //   ),
      //   backgroundColor: AppColors.backgroundLight,
      //   elevation: 0,
      // ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppDimensions.spacing20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Account Settings
            Text(
              AppStrings.accountSettings(context),
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
            ),
            const SizedBox(height: AppDimensions.spacing16),
            _buildSettingCard([
              _buildListTile(
                title: AppStrings.changePassword(context),
                subtitle: AppStrings.updateAccountPassword(context),
                icon: Icons.lock,
                onTap: _changePassword,
              ),
              _buildDivider(),
              _buildListTile(
                title: AppStrings.twoFactorAuthentication(context),
                subtitle: AppStrings.addExtraLayerSecurity(context),
                icon: Icons.security,
                trailing: Switch(
                  value: false,
                  onChanged: (value) {
                    // TODO: Implement 2FA
                  },
                ),
              ),
              _buildDivider(),
              _buildListTile(
                title: AppStrings.accountRecovery(context),
                subtitle: AppStrings.manageRecoveryOptions(context),
                icon: Icons.restore,
                onTap: _accountRecovery,
              ),
            ], color: Theme.of(context).cardTheme.color),

            const SizedBox(height: AppDimensions.spacing32),

            // Notification Settings
            Text(
              'Notifications', // TODO: Add to localization
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
            ),
            const SizedBox(height: AppDimensions.spacing16),
            _buildSettingCard([
              _buildListTile(
                title: 'Push Notifications',
                subtitle: 'Receive notifications on your device',
                icon: Icons.notifications,
                trailing: Switch(
                  value: _notificationsEnabled,
                  onChanged: (value) =>
                      setState(() => _notificationsEnabled = value),
                ),
              ),
              _buildDivider(),
              _buildListTile(
                title: 'Email Updates',
                subtitle: 'Receive updates via email',
                icon: Icons.email,
                trailing: Switch(
                  value: _emailUpdates,
                  onChanged: (value) => setState(() => _emailUpdates = value),
                ),
              ),
              _buildDivider(),
              _buildListTile(
                title: 'Order Notifications',
                subtitle: 'Get notified about new orders',
                icon: Icons.shopping_cart,
                trailing: Switch(
                  value: true,
                  onChanged: (value) {
                    // TODO: Implement order notifications setting
                  },
                ),
              ),
            ], color: Theme.of(context).cardTheme.color),

            const SizedBox(height: AppDimensions.spacing32),

            // Appearance
            Text(
              'Appearance', // TODO: Add to localization
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
            ),
            const SizedBox(height: AppDimensions.spacing16),
            Consumer<ThemeController>(
              builder: (context, theme, child) => _buildSettingCard([
                _buildListTile(
                  title: AppStrings.theme(context),
                  subtitle: AppStrings.selectTheme(context),
                  icon: Icons.palette,
                  trailing: DropdownButton<String>(
                    value: _themeMode,
                    items: [
                      DropdownMenuItem(
                        value: 'system',
                        child: Text(AppStrings.system(context)),
                      ),
                      DropdownMenuItem(
                        value: 'light',
                        child: Text(AppStrings.light(context)),
                      ),
                      DropdownMenuItem(
                        value: 'dark',
                        child: Text(AppStrings.dark(context)),
                      ),
                    ],
                    onChanged: (value) {
                      ThemeMode themeMode = ThemeMode.system;
                      if (value == 'light') {
                        themeMode = ThemeMode.light;
                      } else if (value == 'dark') {
                        themeMode = ThemeMode.dark;
                      } else {
                        themeMode = ThemeMode.system;
                      }
                      setState(() => _themeMode = value!);
                      theme.changeThemeMode(themeMode);
                    },
                    underline: const SizedBox(),
                  ),
                ),
                _buildDivider(),
                Consumer<LocaleController>(
                  builder: (context, localeController, child) => _buildListTile(
                    title: AppStrings.language(context),
                    subtitle: AppStrings.selectLanguage(context),
                    icon: Icons.language,
                    trailing: DropdownButton<String>(
                      value: _language,
                      items: [
                        DropdownMenuItem(
                          value: 'ar',
                          child: Text('العربية'),
                        ),
                        DropdownMenuItem(
                          value: 'en',
                          child: Text('English'),
                        ),
                      ],
                      onChanged: (value) {
                        Locale newLocale = const Locale('en');
                        if (value == 'ar') {
                          newLocale = const Locale('ar');
                        }
                        setState(() => _language = value!);
                        localeController.changeLocale(newLocale);
                      },
                      underline: const SizedBox(),
                    ),
                  ),
                ),
              ], color: Theme.of(context).cardTheme.color),
            ),

            const SizedBox(height: AppDimensions.spacing32),

            // Data & Privacy
            Text(
              'Data & Privacy', // TODO: Add to localization
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
            ),
            const SizedBox(height: AppDimensions.spacing16),
            _buildSettingCard([
              _buildListTile(
                title: 'Data Export',
                subtitle: 'Download your data',
                icon: Icons.download,
                onTap: _exportData,
              ),
              _buildDivider(),
              _buildListTile(
                title: 'Auto Backup',
                subtitle: 'Automatically backup data',
                icon: Icons.backup,
                trailing: Switch(
                  value: _autoBackup,
                  onChanged: (value) => setState(() => _autoBackup = value),
                ),
              ),
              _buildDivider(),
              _buildListTile(
                title: 'Privacy Policy',
                subtitle: 'Read our privacy policy',
                icon: Icons.privacy_tip,
                onTap: _viewPrivacyPolicy,
              ),
              _buildDivider(),
              _buildListTile(
                title: 'Terms of Service',
                subtitle: 'Read our terms of service',
                icon: Icons.description,
                onTap: _viewTermsOfService,
              ),
            ], color: Theme.of(context).cardTheme.color),

            const SizedBox(height: AppDimensions.spacing32),

            // Support
            Text(
              'Support', // TODO: Add to localization
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
            ),
            const SizedBox(height: AppDimensions.spacing16),
            _buildSettingCard([
              _buildListTile(
                title: AppStrings.helpCenter(context),
                subtitle: AppStrings.contactSupport(context),
                icon: Icons.help,
                onTap: _openHelpCenter,
              ),
              _buildDivider(),
              _buildListTile(
                title: AppStrings.contactSupport(context),
                subtitle: 'Reach out to our team', // TODO: Add to localization
                icon: Icons.support_agent,
                onTap: _contactSupport,
              ),
              _buildDivider(),
              _buildListTile(
                title: AppStrings.reportIssue(context),
                subtitle: 'Report a bug or issue', // TODO: Add to localization
                icon: Icons.bug_report,
                onTap: _reportIssue,
              ),
            ], color: Theme.of(context).cardTheme.color),

            const SizedBox(height: AppDimensions.spacing32),

            // Danger Zone
            Text(
              'Danger Zone', // TODO: Add to localization
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                    color: AppColors.accentRed,
                  ),
            ),
            const SizedBox(height: AppDimensions.spacing16),
            _buildSettingCard([
              _buildListTile(
                title: AppStrings.deleteAllData(context),
                subtitle: AppStrings.permanentlyDeleteData(context),
                icon: Icons.delete_forever,
                iconColor: AppColors.accentRed,
                onTap: _deleteAllData,
              ),
              _buildDivider(),
              _buildListTile(
                title: AppStrings.resetPlatform(context),
                subtitle: AppStrings.resetPlatformInitialState(context),
                icon: Icons.refresh,
                iconColor: AppColors.accentRed,
                onTap: _resetPlatform,
              ),
            ],
                color: Theme.of(context).brightness == Brightness.dark
                    ? AppColors.accentRed.withOpacity(0.1)
                    : AppColors.accentRed.withOpacity(0.05)),

            const SizedBox(height: AppDimensions.spacing32),

            // Save Changes
            CustomButton(
              text: AppStrings.settingsSaved(context),
              onPressed: _saveSettings,
              type: ButtonType.primary,
              size: ButtonSize.large,
            ),

            const SizedBox(height: AppDimensions.spacing20),
          ],
        ),
      ),
    );
  }

  Widget _buildSettingCard(List<Widget> children, {Color? color}) {
    return Container(
      decoration: BoxDecoration(
        color: color ?? Theme.of(context).cardTheme.color,
        borderRadius: BorderRadius.circular(AppDimensions.radius12),
        boxShadow: [AppShadows.small],
      ),
      child: Column(
        children: children,
      ),
    );
  }

  Widget _buildListTile({
    required String title,
    required String subtitle,
    required IconData icon,
    Color? iconColor,
    Widget? trailing,
    VoidCallback? onTap,
  }) {
    return ListTile(
      leading: Icon(
        icon,
        color: iconColor ?? Theme.of(context).colorScheme.primary,
        size: 24,
      ),
      title: Text(
        title,
        style: Theme.of(context).textTheme.bodyLarge?.copyWith(
              fontWeight: FontWeight.w600,
            ),
      ),
      subtitle: Text(
        subtitle,
        style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: Theme.of(context).colorScheme.onSurface.withOpacity(0.6),
            ),
      ),
      trailing: trailing,
      onTap: onTap,
      contentPadding: const EdgeInsets.symmetric(
        horizontal: AppDimensions.spacing20,
        vertical: AppDimensions.spacing8,
      ),
    );
  }

  Widget _buildDivider() {
    return Divider(
      height: 1,
      thickness: 1,
      color: Theme.of(context).dividerTheme.color,
      indent: AppDimensions.spacing20,
      endIndent: AppDimensions.spacing20,
    );
  }

  void _changePassword() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Change password feature coming soon!')),
    );
  }

  void _accountRecovery() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Account recovery feature coming soon!')),
    );
  }

  void _exportData() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Data export feature coming soon!')),
    );
  }

  void _viewPrivacyPolicy() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Privacy policy feature coming soon!')),
    );
  }

  void _viewTermsOfService() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Terms of service feature coming soon!')),
    );
  }

  void _openHelpCenter() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Help center feature coming soon!')),
    );
  }

  void _contactSupport() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Contact support feature coming soon!')),
    );
  }

  void _reportIssue() {
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Report issue feature coming soon!')),
    );
  }

  void _deleteAllData() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(AppStrings.deleteAllData(context)),
        content: Text(AppStrings.deleteAllPlatformData(context)),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(
              AppStrings.cancel(context),
              style: TextStyle(color: AppColors.textSecondary),
            ),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Data deletion initiated')),
              );
            },
            child: Text(
              AppStrings.delete(context),
              style: TextStyle(color: AppColors.accentRed),
            ),
          ),
        ],
      ),
    );
  }

  void _resetPlatform() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(AppStrings.resetPlatform(context)),
        content: Text(AppStrings.resetPlatformInitialState(context)),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(
              AppStrings.cancel(context),
              style: TextStyle(color: AppColors.textSecondary),
            ),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('Platform reset initiated')),
              );
            },
            child: Text(
              AppStrings.reset(context),
              style: TextStyle(color: AppColors.accentRed),
            ),
          ),
        ],
      ),
    );
  }

  void _saveSettings() {
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text(AppStrings.settingsSaved(context))),
    );
  }
}
