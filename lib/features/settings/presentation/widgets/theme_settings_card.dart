import 'package:flutter/material.dart';
import 'package:provider/provider.dart';

import '../../../../utils/themes/theme_controller.dart';

class ThemeSettingsCard extends StatefulWidget {
  const ThemeSettingsCard({super.key});

  @override
  State<ThemeSettingsCard> createState() => _ThemeSettingsCardState();
}

class _ThemeSettingsCardState extends State<ThemeSettingsCard> with TickerProviderStateMixin {
  late AnimationController _animationController;
  late Animation<double> _slideAnimation;
  late Animation<double> _fadeAnimation;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      duration: const Duration(milliseconds: 800),
      vsync: this,
    );

    _slideAnimation = Tween<double>(begin: -50, end: 0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Curves.elasticOut,
      ),
    );

    _fadeAnimation = Tween<double>(begin: 0.0, end: 1.0).animate(
      CurvedAnimation(
        parent: _animationController,
        curve: Curves.easeIn,
      ),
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

    return AnimatedBuilder(
      animation: _animationController,
      builder: (context, child) {
        return Transform.translate(
          offset: Offset(0, _slideAnimation.value),
          child: Opacity(
            opacity: _fadeAnimation.value,
            child: Container(
              margin: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  colors: themeProvider.themeMode == ThemeMode.light
                      ? [Colors.yellow.shade100, Colors.orange.shade50]
                      : themeProvider.themeMode == ThemeMode.dark
                          ? [
                              Colors.purple.shade100,
                              Colors.blue.shade900.withOpacity(0.3)
                            ]
                          : [Colors.white, Colors.grey.shade100],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.1),
                    blurRadius: 20,
                    offset: const Offset(0, 8),
                  ),
                ],
                border: Border.all(
                  color: Theme.of(context).primaryColor.withOpacity(0.2),
                  width: 1.5,
                ),
              ),
              child: Padding(
                padding: const EdgeInsets.all(24),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Container(
                          padding: const EdgeInsets.all(14),
                          decoration: BoxDecoration(
                            gradient: LinearGradient(
                              colors: _getThemeColors(themeProvider.themeMode),
                            ),
                            borderRadius: BorderRadius.circular(18),
                            boxShadow: [
                              BoxShadow(
                                color: _getIconColor(themeProvider.themeMode).withOpacity(0.3),
                                blurRadius: 10,
                                spreadRadius: 2,
                              ),
                            ],
                          ),
                          child: Icon(
                            _getThemeIcon(themeProvider.themeMode),
                            color: Colors.white,
                            size: 32,
                          ),
                        ),
                        const SizedBox(width: 20),
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                'مظهر التطبيق',
                                style: Theme.of(context).textTheme.titleLarge?.copyWith(
                                  fontWeight: FontWeight.bold,
                                  color: _getTextColor(themeProvider.themeMode),
                                ),
                              ),
                              const SizedBox(height: 4),
                              Text(
                                'اختر المظهر الذي يناسب تفضيلاتك البصرية',
                                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                                  color: _getTextColor(themeProvider.themeMode).withOpacity(0.7),
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 32),

                    Row(
                      children: [
                        Expanded(
                          child: _buildThemeOption(
                            context: context,
                            themeMode: ThemeMode.light,
                            currentThemeMode: themeProvider.themeMode,
                            icon: Icons.light_mode,
                            title: 'فاتح',
                            subtitle: 'مشرق ومناسب للاستخدام النهاري',
                            colors: [Colors.yellow.shade400, Colors.orange.shade500],
                            onTap: () => themeProvider.changeThemeMode(ThemeMode.light),
                          ),
                        ),
                        const SizedBox(width: 16),
                        Expanded(
                          child: _buildThemeOption(
                            context: context,
                            themeMode: ThemeMode.dark,
                            currentThemeMode: themeProvider.themeMode,
                            icon: Icons.dark_mode,
                            title: 'داكن',
                            subtitle: 'مريح للعينين في الليل',
                            colors: [Colors.purple.shade600, Colors.blue.shade900],
                            onTap: () => themeProvider.changeThemeMode(ThemeMode.dark),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    _buildThemeOption(
                      context: context,
                      themeMode: ThemeMode.system,
                      currentThemeMode: themeProvider.themeMode,
                      icon: Icons.auto_mode,
                      title: 'تلقائي',
                      subtitle: 'يتبع إعدادات النظام',
                      colors: [Colors.blue.shade400, Colors.green.shade500],
                      isFullWidth: true,
                      onTap: () => themeProvider.changeThemeMode(ThemeMode.system),
                    ),

                    const SizedBox(height: 24),

                    // Tip section
                    Container(
                      padding: const EdgeInsets.all(16),
                      decoration: BoxDecoration(
                        color: Colors.white.withOpacity(0.6),
                        borderRadius: BorderRadius.circular(12),
                        border: Border.all(
                          color: Theme.of(context).primaryColor.withOpacity(0.2),
                        ),
                      ),
                      child: Row(
                        children: [
                          AnimatedSwitcher(
                            duration: const Duration(milliseconds: 300),
                            child: Icon(
                              key: ValueKey(themeProvider.themeMode),
                              _getThemeIcon(themeProvider.themeMode),
                              color: _getIconColor(themeProvider.themeMode),
                              size: 24,
                            ),
                          ),
                          const SizedBox(width: 12),
                          Expanded(
                            child: Text(
                              'يتم حفظ تفضيلاتك تلقائياً وتطبيقها فوراً',
                              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                                fontWeight: FontWeight.w500,
                                color: _getTextColor(themeProvider.themeMode),
                              ),
                              textAlign: TextAlign.right,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildThemeOption({
    required BuildContext context,
    required ThemeMode themeMode,
    required ThemeMode currentThemeMode,
    required IconData icon,
    required String title,
    required String subtitle,
    required List<Color> colors,
    required VoidCallback onTap,
    bool isFullWidth = false,
  }) {
    final isSelected = themeMode == currentThemeMode;

    return GestureDetector(
      onTap: onTap,
      child: AnimatedContainer(
        duration: const Duration(milliseconds: 300),
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          gradient: isSelected
              ? LinearGradient(
                  colors: colors,
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                )
              : LinearGradient(
                  colors: [Colors.white, Colors.grey.shade50],
                ),
          borderRadius: BorderRadius.circular(16),
          border: Border.all(
            color: isSelected ? colors.first : Colors.grey.shade300,
            width: isSelected ? 2 : 1,
          ),
          boxShadow: isSelected
              ? [
                  BoxShadow(
                    color: colors.first.withOpacity(0.4),
                    blurRadius: 12,
                    offset: const Offset(0, 4),
                  ),
                ]
              : [],
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: const EdgeInsets.all(8),
              decoration: BoxDecoration(
                color: isSelected ? Colors.white.withOpacity(0.2) : Colors.grey.shade100,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Icon(
                icon,
                color: isSelected ? Colors.white : Colors.grey.shade700,
                size: 24,
              ),
            ),
            if (!isFullWidth) const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: isFullWidth ? CrossAxisAlignment.center : CrossAxisAlignment.start,
                children: [
                  Text(
                    title,
                    style: Theme.of(context).textTheme.bodyLarge?.copyWith(
                          fontWeight: FontWeight.w600,
                          color: isSelected ? Colors.white : Colors.grey.shade800,
                        ),
                    textAlign: isFullWidth ? TextAlign.center : TextAlign.start,
                  ),
                  const SizedBox(height: 2),
                  Text(
                    subtitle,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: isSelected ? Colors.white.withOpacity(0.8) : Colors.grey.shade600,
                        ),
                    textAlign: isFullWidth ? TextAlign.center : TextAlign.start,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ],
              ),
            ),
            if (isSelected) ...[
              const SizedBox(width: 8),
              Container(
                padding: const EdgeInsets.all(4),
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Icon(
                  Icons.check,
                  color: colors.first,
                  size: 16,
                ),
              ),
            ],
          ],
        ),
      ),
    );
  }

  List<Color> _getThemeColors(ThemeMode themeMode) {
    switch (themeMode) {
      case ThemeMode.light:
        return [Colors.yellow.shade400, Colors.orange.shade500];
      case ThemeMode.dark:
        return [Colors.purple.shade600, Colors.blue.shade800];
      case ThemeMode.system:
        return [Colors.blue.shade400, Colors.green.shade500];
    }
  }

  Color _getIconColor(ThemeMode themeMode) {
    switch (themeMode) {
      case ThemeMode.light:
        return Colors.orange.shade600;
      case ThemeMode.dark:
        return Colors.purple.shade400;
      case ThemeMode.system:
        return Colors.teal;
    }
  }

  Color _getTextColor(ThemeMode themeMode) {
    switch (themeMode) {
      case ThemeMode.light:
        return Colors.orange.shade800;
      case ThemeMode.dark:
        return Colors.grey.shade800;
      case ThemeMode.system:
        return Colors.teal.shade800;
    }
  }

  IconData _getThemeIcon(ThemeMode themeMode) {
    switch (themeMode) {
      case ThemeMode.light:
        return Icons.light_mode;
      case ThemeMode.dark:
        return Icons.dark_mode;
      case ThemeMode.system:
        return Icons.auto_mode;
    }
  }
}
