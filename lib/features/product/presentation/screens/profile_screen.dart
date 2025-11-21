import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../auth/presentation/provider/auth_provider.dart';
import '../../../../utils/constants.dart';
import '../../../../widgets/custom_button.dart';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final TextEditingController _nameController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _phoneController = TextEditingController();
  final TextEditingController _addressController = TextEditingController();

  @override
  void initState() {
    super.initState();
    final authProvider = Provider.of<AuthProvider>(context, listen: false);
    if (authProvider.currentUser != null) {
      _nameController.text = authProvider.currentUser!.fullName;
      _emailController.text = authProvider.currentUser!.email!;
      _phoneController.text = authProvider.currentUser!.phoneNumber!;
      _addressController.text = ''; // Address not in User model
    }
  }

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _phoneController.dispose();
    _addressController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final authProvider = Provider.of<AuthProvider>(context);

    return Scaffold(
      appBar: AppBar(
        title: Text(
          'Profile',
          style: Theme.of(context).textTheme.titleLarge?.copyWith(
                fontWeight: FontWeight.w700,
                color: AppColors.primaryDark,
              ),
        ),
        backgroundColor: AppColors.backgroundLight,
        elevation: 0,
        actions: [
          TextButton(
            onPressed: _saveProfile,
            child: Text(
              'Save',
              style: TextStyle(
                color: AppColors.primaryDark,
                fontWeight: FontWeight.w600,
              ),
            ),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(AppDimensions.spacing20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Profile Header
            Center(
              child: Column(
                children: [
                  Container(
                    width: 100,
                    height: 100,
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: AppColors.secondarySilver.withOpacity(0.2),
                      border: Border.all(
                        color: AppColors.primaryDark.withOpacity(0.2),
                        width: 2,
                      ),
                    ),
                    child: Icon(
                      Icons.person,
                      size: 50,
                      color: AppColors.primaryDark,
                    ),
                  ),
                  const SizedBox(height: AppDimensions.spacing12),
                  Text(
                    authProvider.currentUser?.fullName ?? 'User',
                    style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w700,
                        ),
                  ),
                  const SizedBox(height: AppDimensions.spacing4),
                  Text(
                    authProvider.currentUser?.email ?? '',
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                          color: AppColors.textSecondary,
                        ),
                  ),
                  const SizedBox(height: AppDimensions.spacing16),
                  CustomButton(
                    text: 'Change Photo',
                    onPressed: _changePhoto,
                    type: ButtonType.secondary,
                    size: ButtonSize.small,
                  ),
                ],
              ),
            ),

            const SizedBox(height: AppDimensions.spacing32),

            // Personal Information
            Text(
              'Personal Information',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
            ),
            const SizedBox(height: AppDimensions.spacing16),

            _buildTextField(
              controller: _nameController,
              label: 'Full Name',
              icon: Icons.person,
            ),
            const SizedBox(height: AppDimensions.spacing16),

            _buildTextField(
              controller: _emailController,
              label: 'Email',
              icon: Icons.email,
              keyboardType: TextInputType.emailAddress,
            ),
            const SizedBox(height: AppDimensions.spacing16),

            _buildTextField(
              controller: _phoneController,
              label: 'Phone Number',
              icon: Icons.phone,
              keyboardType: TextInputType.phone,
            ),
            const SizedBox(height: AppDimensions.spacing16),

            _buildTextField(
              controller: _addressController,
              label: 'Address',
              icon: Icons.location_on,
              maxLines: 3,
            ),

            const SizedBox(height: AppDimensions.spacing32),

            // Account Settings
            Text(
              'Account Settings',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
            ),
            const SizedBox(height: AppDimensions.spacing16),

            _buildSettingsTile(
              title: 'Change Password',
              icon: Icons.lock,
              onTap: _changePassword,
            ),

            _buildSettingsTile(
              title: 'Notification Preferences',
              icon: Icons.notifications,
              onTap: _notificationPreferences,
            ),

            _buildSettingsTile(
              title: 'Privacy Settings',
              icon: Icons.privacy_tip,
              onTap: _privacySettings,
            ),

            const SizedBox(height: AppDimensions.spacing32),

            // Account Actions
            Text(
              'Account Actions',
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w600,
                  ),
            ),
            const SizedBox(height: AppDimensions.spacing16),

            _buildSettingsTile(
              title: 'Order History',
              icon: Icons.history,
              onTap: _viewOrderHistory,
            ),

            _buildSettingsTile(
              title: 'Saved Addresses',
              icon: Icons.location_on,
              onTap: _savedAddresses,
            ),

            _buildSettingsTile(
              title: 'Payment Methods',
              icon: Icons.payment,
              onTap: _paymentMethods,
            ),

            const SizedBox(height: AppDimensions.spacing32),

            // Logout Button
            CustomButton(
              text: 'Logout',
              onPressed: _logout,
              type: ButtonType.primary,
              size: ButtonSize.large,
            ),

            const SizedBox(height: AppDimensions.spacing20),
          ],
        ),
      ),
    );
  }

  Widget _buildTextField({
    required TextEditingController controller,
    required String label,
    required IconData icon,
    TextInputType keyboardType = TextInputType.text,
    int maxLines = 1,
  }) {
    return TextField(
      controller: controller,
      keyboardType: keyboardType,
      maxLines: maxLines,
      decoration: InputDecoration(
        labelText: label,
        prefixIcon: Icon(icon, color: AppColors.primaryDark),
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppDimensions.radius8),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppDimensions.radius8),
          borderSide: BorderSide(
            color: AppColors.secondarySilver,
            width: 1,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(AppDimensions.radius8),
          borderSide: BorderSide(
            color: AppColors.primaryDark,
            width: 2,
          ),
        ),
        filled: true,
        fillColor: AppColors.backgroundLight,
      ),
    );
  }

  Widget _buildSettingsTile({
    required String title,
    required IconData icon,
    required VoidCallback onTap,
  }) {
    return InkWell(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(
          vertical: AppDimensions.spacing16,
          horizontal: AppDimensions.spacing20,
        ),
        margin: const EdgeInsets.only(bottom: AppDimensions.spacing8),
        decoration: BoxDecoration(
          color: AppColors.backgroundLight,
          borderRadius: BorderRadius.circular(AppDimensions.radius8),
          boxShadow: [AppShadows.small],
        ),
        child: Row(
          children: [
            Icon(icon, color: AppColors.primaryDark, size: 24),
            const SizedBox(width: AppDimensions.spacing16),
            Expanded(
              child: Text(
                title,
                style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                      fontWeight: FontWeight.w500,
                    ),
              ),
            ),
            Icon(
              Icons.arrow_forward_ios,
              color: AppColors.textSecondary,
              size: 16,
            ),
          ],
        ),
      ),
    );
  }

  void _changePhoto() {
    // Implement photo change functionality
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Photo change feature coming soon!')),
    );
  }

  void _saveProfile() {
    // Implement save profile functionality
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Profile saved successfully!')),
    );
  }

  void _changePassword() {
    // Navigate to change password screen
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Change password feature coming soon!')),
    );
  }

  void _notificationPreferences() {
    // Navigate to notification preferences screen
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Notification preferences coming soon!')),
    );
  }

  void _privacySettings() {
    // Navigate to privacy settings screen
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Privacy settings coming soon!')),
    );
  }

  void _viewOrderHistory() {
    // Navigate to order history screen
    Navigator.of(context).pushNamed('/order-history');
  }

  void _savedAddresses() {
    // Navigate to saved addresses screen
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Saved addresses feature coming soon!')),
    );
  }

  void _paymentMethods() {
    // Navigate to payment methods screen
    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Payment methods feature coming soon!')),
    );
  }

  void _logout() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Logout'),
        content: const Text('Are you sure you want to logout?'),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(
              'Cancel',
              style: TextStyle(color: AppColors.textSecondary),
            ),
          ),
          TextButton(
            onPressed: () {
              Navigator.of(context).pop();
              Provider.of<AuthProvider>(context, listen: false).logout();
              Navigator.of(context)
                  .pushNamedAndRemoveUntil('/', (route) => false);
            },
            child: Text(
              'Logout',
              style: TextStyle(color: AppColors.error),
            ),
          ),
        ],
      ),
    );
  }
}
