import 'package:flutter/material.dart';
import 'package:provider/provider.dart';
import '../../../auth/presentation/provider/auth_provider.dart';
import '../../../payment/presentation/provider/payment_provider.dart';
import '../../../favorites/presentation/provider/favorites_provider.dart';
import '../../../order/presentation/provider/order_provider.dart';
import '../../../../widgets/responsive_layout.dart';
import '../../../../utils/constants.dart';
import '../../../../utils/themes/theme_controller.dart';
import '../../../../utils/locale_controller.dart';
import '../../../../core/widgets/app_header_widget.dart';
import '../widgets/settings_card.dart';
import '../widgets/settings_section_header.dart';
import '../widgets/notification_settings_card.dart';
import '../widgets/theme_settings_card.dart';

class SettingsScreen extends StatefulWidget {
  const SettingsScreen({super.key});

  @override
  State<SettingsScreen> createState() => _SettingsScreenState();
}

class _SettingsScreenState extends State<SettingsScreen> with TickerProviderStateMixin {
  bool _pushNotifications = true;
  bool _emailNotifications = true;
  bool _smsNotifications = false;
  bool _marketingEmails = false;
  bool _biometricAuth = false;

  late AnimationController _animationController;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );
    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(parent: _animationController, curve: Curves.easeInOut),
    );
    _animationController.forward();
  }

  @override
  void dispose() {
    _animationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final themeProvider = Provider.of<ThemeController>(context);
    final localeProvider = Provider.of<LocaleController>(context);
    final authProvider = Provider.of<AuthProvider>(context);
    final paymentProvider = Provider.of<PaymentProvider>(context);
    final favoritesProvider = Provider.of<FavoritesProvider>(context);
    final orderProvider = Provider.of<OrderProvider>(context);

    return ResponsiveLayout(
      showBottomNav: false,
      showAppBar: false,
      body: Container(
        decoration: BoxDecoration(
          gradient: LinearGradient(
            colors: [
              Theme.of(context).scaffoldBackgroundColor,
              Theme.of(context).scaffoldBackgroundColor.withOpacity(0.95),
            ],
            begin: Alignment.topCenter,
            end: Alignment.bottomCenter,
          ),
        ),
        child: SingleChildScrollView(
          child: Column(
            children: [
              // Standard App Header
              const AppHeaderWidget(),
                Container(
          
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [
                Theme.of(context).scaffoldBackgroundColor,
                Theme.of(context).scaffoldBackgroundColor.withOpacity(0.9),
              ],
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
            ),
          ),
          child: FadeTransition(
            opacity: _fadeAnimation,
            child: CustomScrollView(
              shrinkWrap: true,
              slivers: [
                SliverPadding(
                  padding: const EdgeInsets.only(top: 90),
                  sliver: SliverList(
                    delegate: SliverChildListDelegate([
                      // Welcome Header
                      Container(
                        margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 16),
                        padding: const EdgeInsets.all(20),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            colors: [
                              Colors.blue.shade400,
                              Colors.purple.shade500,
                            ],
                          ),
                          borderRadius: BorderRadius.circular(20),
                          boxShadow: [
                            BoxShadow(
                              color: Colors.blue.shade200.withOpacity(0.5),
                              blurRadius: 15,
                              offset: const Offset(0, 8),
                            ),
                          ],
                        ),
                        child: Column(
                          children: [
                            Row(
                              children: [
                                Container(
                                  padding: const EdgeInsets.all(12),
                                  decoration: BoxDecoration(
                                    color: Colors.white.withOpacity(0.2),
                                    borderRadius: BorderRadius.circular(16),
                                  ),
                                  child: const Icon(
                                    Icons.waving_hand,
                                    color: Colors.white,
                                    size: 28,
                                  ),
                                ),
                                const SizedBox(width: 16),
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment: CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        'مرحباً ${authProvider.user?.firstName ?? 'بك'}!',
                                        style: const TextStyle(
                                          color: Colors.white,
                                          fontSize: 18,
                                          fontWeight: FontWeight.bold,
                                        ),
                                      ),
                                      const SizedBox(height: 4),
                                      const Text(
                                        'إدارة إعدادات حسابك وتفضيلاتك',
                                        style: TextStyle(
                                          color: Colors.white,
                                          fontSize: 12,
                                          fontWeight: FontWeight.w300,
                                        ),
                                      ),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
          
                      // Profile Section
                      SettingsSectionHeader(
                        title: 'الملف الشخصي',
                        icon: Icons.person,
                        iconColor: Colors.green,
                      ),
                      SettingsCard(
                        title: 'معلومات الحساب',
                        subtitle: authProvider.user?.email ?? 'لم يتم تسجيل الدخول',
                        leading: CircleAvatar(
                          radius: 24,
                          backgroundColor: Theme.of(context).primaryColor.withOpacity(0.1),
                          child: Icon(
                            Icons.person,
                            color: Theme.of(context).primaryColor,
                          ),
                        ),
                        onTap: () => _showProfileDialog(context, authProvider),
                      ),
                      SettingsCard(
                        title: 'طلباتي',
                        subtitle: '${orderProvider.orders.length} طلب',
                        leading: const Icon(Icons.shopping_bag, color: Colors.blue),
                        onTap: () => Navigator.pushNamed(context, '/orders'),
                      ),
                      SettingsCard(
                        title: 'المفضلة',
                        subtitle: '${favoritesProvider.favorites.length} عنصر',
                        leading: const Icon(Icons.favorite, color: Colors.red),
                        onTap: () => Navigator.pushNamed(context, '/favorites'),
                      ),
                      SettingsCard(
                        title: 'المدفوعات',
                        subtitle: '${paymentProvider.totalSpent.toStringAsFixed(2)} ريال',
                        leading: const Icon(Icons.payment, color: Colors.green),
                        onTap: () => _showAccountStats(context, paymentProvider),
                      ),
                    ]),
                  ),
                ),
          
                // Business Dashboard (if applicable)
                if (authProvider.isStore || authProvider.isCompany || authProvider.isAdmin)
                  SliverList(
                    delegate: SliverChildListDelegate([
                      SettingsSectionHeader(
                        title: 'لوحة التحكم',
                        icon: Icons.business,
                        iconColor: Colors.orange,
                      ),
                      SettingsCard(
                        title: authProvider.isAdmin
                            ? 'لوحة الإدارة'
                            : authProvider.isStore
                                ? 'لوحة المتجر'
                                : 'لوحة الشركة',
                        subtitle: 'إدارة أعمالك والمنتجات',
                        leading: Icon(
                          authProvider.isAdmin
                              ? Icons.admin_panel_settings
                              : authProvider.isStore
                                  ? Icons.store
                                  : Icons.business,
                          color: Colors.orange,
                        ),
                        onTap: () {
                          if (authProvider.isAdmin) {
                            ScaffoldMessenger.of(context).showSnackBar(
                              const SnackBar(content: Text('لوحة الإدارة ستكون متاحة قريباً')),
                            );
                          } else if (authProvider.isStore) {
                            Navigator.pushNamed(context, '/store-dashboard');
                          } else if (authProvider.isCompany) {
                            Navigator.pushNamed(context, '/company-dashboard');
                          }
                        },
                      ),
                    ]),
                  ),
          
                // Appearance & Language Section
                SliverList(
                  delegate: SliverChildListDelegate([
                    SettingsSectionHeader(
                      title: 'المظهر واللغة',
                      icon: Icons.palette,
                      iconColor: Colors.purple,
                    ),
                    Container(
                      margin: const EdgeInsets.symmetric(horizontal: 16),
                      padding: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        color: Theme.of(context).cardColor,
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.black.withOpacity(0.05),
                            blurRadius: 10,
                            offset: const Offset(0, 4),
                          ),
                        ],
                      ),
                      child: Column(
                        children: [
                          _buildThemeSelector(context, themeProvider),
                          const Divider(height: 32),
                          SettingsCard(
                            title: 'اللغة',
                            subtitle: 'العربية (Arabic)',
                            leading: const Icon(Icons.language, color: Colors.blue),
                            onTap: () => _showLanguageDialog(context, localeProvider),
                          ),
                        ],
                      ),
                    ),
                  ]),
                ),
          
                // Notifications Section with modern card
                SliverList(
                  delegate: SliverChildListDelegate([
                    SettingsSectionHeader(
                      title: 'الإشعارات',
                      icon: Icons.notifications,
                      iconColor: Colors.blue,
                    ),
                    NotificationSettingsCard(
                      onPushNotificationsChanged: (value) => setState(() => _pushNotifications = value),
                      onEmailNotificationsChanged: (value) => setState(() => _emailNotifications = value),
                      onSmsNotificationsChanged: (value) => setState(() => _smsNotifications = value),
                      onMarketingEmailsChanged: (value) => setState(() => _marketingEmails = value),
                    ),
                  ]),
                ),
          
                // Security & Privacy Section
                SliverList(
                  delegate: SliverChildListDelegate([
                    SettingsSectionHeader(
                      title: 'الأمان والخصوصية',
                      icon: Icons.security,
                      iconColor: Colors.green,
                    ),
                    SettingsCard(
                      title: 'تغيير كلمة المرور',
                      subtitle: 'تحديث كلمة مرور حسابك',
                      leading: const Icon(Icons.lock, color: Colors.blue),
                      onTap: () => _showChangePasswordDialog(context),
                    ),
                    SettingsCard(
                      title: 'العلامات البيومترية',
                      subtitle: 'استخدم بصمة الإصبع للدخول السريع',
                      leading: const Icon(Icons.fingerprint, color: Colors.green),
                      cardColor: _biometricAuth ? Colors.green.shade50 : null,
                      trailing: Switch(
                        value: _biometricAuth,
                        onChanged: (value) => setState(() => _biometricAuth = value),
                        activeColor: Colors.green,
                      ),
                    ),
                    SettingsCard(
                      title: 'سياسة الخصوصية',
                      subtitle: 'اقرأ كيف نحمي بياناتك',
                      leading: const Icon(Icons.privacy_tip, color: Colors.purple),
                      onTap: () => _showPrivacyDialog(context),
                    ),
                  ]),
                ),
          
                // Support & About Section
                SliverList(
                  delegate: SliverChildListDelegate([
                    SettingsSectionHeader(
                      title: 'المساعدة والدعم',
                      icon: Icons.help,
                      iconColor: Colors.teal,
                    ),
                    SettingsCard(
                      title: 'الدعم الفني',
                      subtitle: 'تواصل معنا للمساعدة',
                      leading: const Icon(Icons.support_agent, color: Colors.blue),
                      onTap: () => _showSupportDialog(context),
                    ),
                    SettingsCard(
                      title: 'إرسال تعليق',
                      subtitle: 'شاركنا اقتراحاتك وملاحظاتك',
                      leading: const Icon(Icons.feedback, color: Colors.orange),
                      onTap: () => _showFeedbackDialog(context),
                    ),
                    SettingsCard(
                      title: 'حول التطبيق',
                      subtitle: 'الإصدار 1.0.0 - برق بنزين',
                      leading: const Icon(Icons.info, color: Colors.green),
                      onTap: () => _showAboutDialog(context),
                    ),
                  ]),
                ),
          
                // Storage Section
                SliverList(
                  delegate: SliverChildListDelegate([
                    SettingsSectionHeader(
                      title: 'التخزين',
                      icon: Icons.storage,
                      iconColor: Colors.grey,
                    ),
                    SettingsCard(
                      title: 'مسح البيانات المؤقتة',
                      subtitle: 'حذف الصور والملفات المحملة مؤقتاً',
                      leading: const Icon(Icons.cleaning_services, color: Colors.purple),
                      onTap: () => _showClearCacheDialog(context),
                    ),
                  ]),
                ),
          
                // Logout Section
                SliverList(
                  delegate: SliverChildListDelegate([
                    const SizedBox(height: 32),
                    Container(
                      margin: const EdgeInsets.all(20),
                      decoration: BoxDecoration(
                        gradient: const LinearGradient(
                          colors: [Colors.red, Colors.redAccent],
                        ),
                        borderRadius: BorderRadius.circular(16),
                        boxShadow: [
                          BoxShadow(
                            color: Colors.red.withOpacity(0.3),
                            blurRadius: 15,
                            offset: const Offset(0, 8),
                          ),
                        ],
                      ),
                      child: Material(
                        color: Colors.transparent,
                        borderRadius: BorderRadius.circular(16),
                        child: InkWell(
                          onTap: () => _showLogoutDialog(context, authProvider),
                          borderRadius: BorderRadius.circular(16),
                          child: const Padding(
                            padding: EdgeInsets.symmetric(vertical: 18, horizontal: 24),
                            child: Row(
                              mainAxisAlignment: MainAxisAlignment.center,
                              children: [
                                Icon(
                                  Icons.logout,
                                  color: Colors.white,
                                  size: 24,
                                ),
                                SizedBox(width: 12),
                                Text(
                                  'تسجيل الخروج',
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontSize: 16,
                                    fontWeight: FontWeight.bold,
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ),
                      ),
                    ),
                    const SizedBox(height: 32),
                  ]),
                ),
              ],
            ),
          ),
                ),
              ]),
        )));
  }

  Widget _buildThemeSelector(BuildContext context, ThemeController themeProvider) {
    return Row(
      children: [
        Expanded(
          child: GestureDetector(
            onTap: () => themeProvider.changeThemeMode(ThemeMode.light),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              padding: const EdgeInsets.all(16),
              margin: const EdgeInsets.only(left: 8, right: 4),
              decoration: BoxDecoration(
                gradient: themeProvider.themeMode == ThemeMode.light
                    ? LinearGradient(
                        colors: [Colors.yellow.shade400, Colors.orange.shade500],
                      )
                    : LinearGradient(
                        colors: [Colors.white, Colors.grey.shade50],
                      ),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: themeProvider.themeMode == ThemeMode.light
                      ? Colors.orange.shade300
                      : Colors.grey.shade300,
                  width: themeProvider.themeMode == ThemeMode.light ? 2 : 1,
                ),
                boxShadow: themeProvider.themeMode == ThemeMode.light
                    ? [
                        BoxShadow(
                          color: Colors.orange.shade200.withOpacity(0.5),
                          blurRadius: 10,
                          offset: const Offset(0, 5),
                        ),
                      ]
                    : [],
              ),
              child: Column(
                children: [
                  Icon(
                    Icons.light_mode,
                    size: 32,
                    color: themeProvider.themeMode == ThemeMode.light
                        ? Colors.white
                        : Colors.grey.shade700,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'فاتح',
                    style: TextStyle(
                      color: themeProvider.themeMode == ThemeMode.light
                          ? Colors.white
                          : Colors.grey.shade800,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
        Expanded(
          child: GestureDetector(
            onTap: () => themeProvider.changeThemeMode(ThemeMode.dark),
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 300),
              padding: const EdgeInsets.all(16),
              margin: const EdgeInsets.only(left: 4, right: 8),
              decoration: BoxDecoration(
                gradient: themeProvider.themeMode == ThemeMode.dark
                    ? LinearGradient(
                        colors: [Colors.purple.shade600, Colors.blue.shade800],
                      )
                    : LinearGradient(
                        colors: [Colors.white, Colors.grey.shade50],
                      ),
                borderRadius: BorderRadius.circular(16),
                border: Border.all(
                  color: themeProvider.themeMode == ThemeMode.dark
                      ? Colors.purple.shade300
                      : Colors.grey.shade300,
                  width: themeProvider.themeMode == ThemeMode.dark ? 2 : 1,
                ),
                boxShadow: themeProvider.themeMode == ThemeMode.dark
                    ? [
                        BoxShadow(
                          color: Colors.purple.shade200.withOpacity(0.5),
                          blurRadius: 10,
                          offset: const Offset(0, 5),
                        ),
                      ]
                    : [],
              ),
              child: Column(
                children: [
                  Icon(
                    Icons.dark_mode,
                    size: 32,
                    color: themeProvider.themeMode == ThemeMode.dark
                        ? Colors.white
                        : Colors.grey.shade700,
                  ),
                  const SizedBox(height: 8),
                  Text(
                    'داكن',
                    style: TextStyle(
                      color: themeProvider.themeMode == ThemeMode.dark
                          ? Colors.white
                          : Colors.grey.shade800,
                      fontWeight: FontWeight.w600,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }

  Widget _buildSection({
    required String title,
    required List<Widget> children,
  }) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.only(
            left: AppDimensions.spacing16,
            bottom: AppDimensions.spacing8,
          ),
          child: Text(
            title,
            style: Theme.of(context).textTheme.titleLarge?.copyWith(
                  fontWeight: FontWeight.w600,
                  color: Theme.of(context).primaryColor,
                ),
          ),
        ),
        Card(
          elevation: 2,
          child: Column(
            children: children,
          ),
        ),
      ],
    );
  }

  void _showLanguageDialog(BuildContext context, LocaleController localeProvider) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('اختر اللغة'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              title: const Text('العربية'),
              leading: const Icon(Icons.language),
              onTap: () {
                localeProvider.changeLocale(const Locale('ar', 'SA'));
                Navigator.pop(context);
              },
            ),
            ListTile(
              title: const Text('English'),
              leading: const Icon(Icons.language),
              onTap: () {
                localeProvider.changeLocale(const Locale('en', 'US'));
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }

  void _showProfileDialog(BuildContext context, AuthProvider authProvider) {
    final nameController = TextEditingController(text: authProvider.user?.fullName ?? '');
    final phoneController = TextEditingController(text: authProvider.user?.phoneNumber ?? '');

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('تعديل الملف الشخصي'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: nameController,
              decoration: const InputDecoration(
                labelText: 'الاسم',
                prefixIcon: Icon(Icons.person),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: phoneController,
              decoration: const InputDecoration(
                labelText: 'رقم الهاتف',
                prefixIcon: Icon(Icons.phone),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('إلغاء'),
          ),
          ElevatedButton(
            onPressed: () {
              // TODO: Update profile
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('تم حفظ التغييرات')),
              );
            },
            child: const Text('حفظ'),
          ),
        ],
      ),
    );
  }

  void _showAccountStats(BuildContext context, PaymentProvider paymentProvider) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('إحصائيات الحساب'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.payments),
              title: const Text('إجمالي المصاريف'),
              trailing: Text('${paymentProvider.totalSpent.toStringAsFixed(2)} ريال'),
            ),
            ListTile(
              leading: const Icon(Icons.pending),
              title: const Text('المدفوعات المعلقة'),
              trailing: Text('${paymentProvider.pendingPayments.length}'),
            ),
            ListTile(
              leading: const Icon(Icons.check_circle, color: Colors.green),
              title: const Text('المدفوعات الناجحة'),
              trailing: Text('${paymentProvider.completedPayments.length}'),
            ),
            ListTile(
              leading: const Icon(Icons.cancel, color: Colors.red),
              title: const Text('المدفوعات الفاشلة'),
              trailing: Text('${paymentProvider.failedPayments.length}'),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('إغلاق'),
          ),
        ],
      ),
    );
  }

  void _showChangePasswordDialog(BuildContext context) {
    final currentPasswordController = TextEditingController();
    final newPasswordController = TextEditingController();
    final confirmPasswordController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('تغيير كلمة المرور'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: currentPasswordController,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: 'كلمة المرور الحالية',
                prefixIcon: Icon(Icons.lock),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: newPasswordController,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: 'كلمة المرور الجديدة',
                prefixIcon: Icon(Icons.lock_outline),
              ),
            ),
            const SizedBox(height: 16),
            TextField(
              controller: confirmPasswordController,
              obscureText: true,
              decoration: const InputDecoration(
                labelText: 'تأكيد كلمة المرور',
                prefixIcon: Icon(Icons.lock_reset),
              ),
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('إلغاء'),
          ),
          ElevatedButton(
            onPressed: () {
              if (newPasswordController.text == confirmPasswordController.text) {
                // TODO: Update password
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('تم تغيير كلمة المرور بنجاح')),
                );
              } else {
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('كلمة المرور غير متطابقة')),
                );
              }
            },
            child: const Text('تغيير'),
          ),
        ],
      ),
    );
  }

  void _showPrivacyDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('سياسة الخصوصية'),
        content: const SingleChildScrollView(
          child: Text(
            'نحن ملتزمون بحماية خصوصيتك وبياناتك الشخصية. '
            'لا نشارك معلوماتك مع أطراف ثالثة دون إذنك، ونستخدم بياناتك '
            'فقط لتحسين خدماتنا.\n\n'
            'للمزيد من المعلومات، يرجى زيارة موقعنا أو الاتصال بنا.',
            textAlign: TextAlign.right,
          ),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('فهمت'),
          ),
        ],
      ),
    );
  }

  void _showFeedbackDialog(BuildContext context) {
    final feedbackController = TextEditingController();

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('إرسال تعليق'),
        content: TextField(
          controller: feedbackController,
          maxLines: 5,
          decoration: const InputDecoration(
            hintText: 'اكتب تعليقك أو اقتراحاتك هنا...',
            border: OutlineInputBorder(),
          ),
          textAlign: TextAlign.right,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('إلغاء'),
          ),
          ElevatedButton(
            onPressed: () {
              // TODO: Send feedback
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('تم إرسال التعليق بنجاح')),
              );
            },
            child: const Text('إرسال'),
          ),
        ],
      ),
    );
  }

  void _showAboutDialog(BuildContext context) {
    showAboutDialog(
      context: context,
      applicationName: 'برق بنزين',
      applicationVersion: '1.0.0',
      applicationLegalese: '© 2025 برق بنزين. جميع الحقوق محفوظة.',
      children: [
        const Padding(
          padding: EdgeInsets.only(top: 16),
          child: Text(
            'تطبيق شامل لقطع غيار السيارات والسيارات المستعملة. '
            'نوفر منصة متكاملة للبيع والشراء مع خدمات التجميل والصيانة.',
            textAlign: TextAlign.right,
          ),
        ),
      ],
    );
  }

  void _showClearCacheDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('مسح الذاكرة المؤقتة'),
        content: const Text(
          'هل أنت متأكد من مسح جميع البيانات المؤقتة؟ '
          'سيتم حذف الصور والملفات المحملة مؤقتاً.',
          textAlign: TextAlign.right,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('إلغاء'),
          ),
          ElevatedButton(
            onPressed: () {
              // TODO: Clear cache
              Navigator.pop(context);
              ScaffoldMessenger.of(context).showSnackBar(
                const SnackBar(content: Text('تم مسح الذاكرة المؤقتة')),
              );
            },
            child: const Text('مسح'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
            ),
          ),
        ],
      ),
    );
  }

  void _showLogoutDialog(BuildContext context, AuthProvider authProvider) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('تسجيل الخروج'),
        content: const Text(
          'هل أنت متأكد من تسجيل الخروج؟',
          textAlign: TextAlign.right,
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('إلغاء'),
          ),
          ElevatedButton(
            onPressed: () {
              authProvider.logout();
              Navigator.of(context).pushReplacementNamed('/login');
            },
            child: const Text('خروج'),
            style: ElevatedButton.styleFrom(
              backgroundColor: Colors.red,
            ),
          ),
        ],
      ),
    );
  }

  void _showSupportDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('الدعم الفني'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text(
              'كيف يمكننا مساعدتك؟',
              style: TextStyle(fontWeight: FontWeight.w600),
            ),
            const SizedBox(height: 16),
            ListTile(
              leading: const Icon(Icons.phone, color: Colors.green),
              title: const Text('اتصل بنا'),
              subtitle: const Text('+966 XX XXX XXXX'),
              onTap: () {
                // TODO: Launch phone call
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('سيتم الاتصال قريباً')),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.chat, color: Colors.blue),
              title: const Text('دردشة مباشرة'),
              subtitle: const Text('متوفر 24/7'),
              onTap: () {
                // TODO: Open live chat
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('خدمة الدردشة ستكون متاحة قريباً')),
                );
              },
            ),
            ListTile(
              leading: const Icon(Icons.email, color: Colors.orange),
              title: const Text('البريد الإلكتروني'),
              subtitle: const Text('support@barq-benzin.com'),
              onTap: () {
                // TODO: Launch email
                Navigator.pop(context);
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(content: Text('سيتم فتح تطبيق البريد')),
                );
              },
            ),
          ],
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: const Text('إغلاق'),
          ),
        ],
      ),
    );
  }
}
