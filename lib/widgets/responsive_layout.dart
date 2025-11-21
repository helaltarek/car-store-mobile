import 'package:flutter/material.dart';
import 'navigation_drawer.dart' as custom_drawer;
import 'top_navigation_bar.dart';
import '../features/bottom navigation bar/presentation/screens/bottom_navigation_bar.dart';
import '../features/cart/presentation/screens/cart_screen.dart';
import '../routes/routes.dart';

class ResponsiveLayout extends StatelessWidget {
  final Widget body;
  final bool showAppBar;
  final bool showDrawer;
  final bool showBottomNav;
  final int currentIndex;
  final Function(int)? onBottomNavTap;
  final String? title;
  final List<Widget>? actions;

  const ResponsiveLayout({
    super.key,
    required this.body,
    this.showAppBar = true,
    this.showDrawer = true,
    this.showBottomNav = false,
    this.currentIndex = 0,
    this.onBottomNavTap,
    this.title,
    this.actions,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        // Check if we're on web/desktop (width > 800) or mobile
        final isDesktop = constraints.maxWidth > 800;

        if (isDesktop) {
          // Desktop/Web layout with top navigation
          return Scaffold(
            appBar: showAppBar ? const TopNavigationBar() : null,
            body: body,
          );
        } else {
          // Mobile layout with drawer navigation
          return Scaffold(
            appBar: showAppBar
                ? AppBar(
                    title: title != null
                        ? Text(
                            title!,
                            style: Theme.of(context)
                                .textTheme
                                .titleLarge
                                ?.copyWith(
                                  color: const Color(0xFF1A1A1A),
                                  fontWeight: FontWeight.w700,
                                ),
                          )
                        : null,
                    backgroundColor:
                        Theme.of(context).appBarTheme.backgroundColor,
                    elevation: 0,
                    actions: [
                      IconButton(
                        icon: Icon(
                          Icons.favorite_border,
                          color: Theme.of(context).iconTheme.color,
                        ),
                        onPressed: () {
                          Navigator.of(context).pushNamed(Routes.favorites);
                        },
                      ),
                      IconButton(
                        icon: Icon(
                          Icons.shopping_cart,
                          color: Theme.of(context).iconTheme.color,
                        ),
                        onPressed: () {
                          Navigator.of(context).push(MaterialPageRoute(
                              builder: (_) => const CartScreen()));
                        },
                      ),
                      ...?actions,
                    ],
                  )
                : null,
            drawer: showDrawer ? const custom_drawer.NavigationDrawer() : null,
            body: body,
            bottomNavigationBar: showBottomNav
                ? CustomBottomNavigationBar(
                    currentIndex: currentIndex,
                    onTap: onBottomNavTap ?? (index) {},
                  )
                : null,
          );
        }
      },
    );
  }
}
