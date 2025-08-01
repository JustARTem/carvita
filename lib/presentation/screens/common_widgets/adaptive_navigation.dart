import 'package:flutter/material.dart';

import 'package:carvita/core/constants/app_routes.dart';
import 'package:carvita/i18n/generated/app_localizations.dart';
import 'package:carvita/presentation/screens/common_widgets/desktop_sidebar.dart';
import 'package:carvita/presentation/screens/common_widgets/main_bottom_navigation_bar.dart';

class AdaptiveNavigation extends StatelessWidget {
  final int currentIndex;
  final Widget child;

  const AdaptiveNavigation({
    super.key,
    required this.currentIndex,
    required this.child,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isDesktop = constraints.maxWidth >= 1270;
        
        if (isDesktop) {
          // Desktop layout with sidebar
          return Scaffold(
            backgroundColor: Theme.of(context).colorScheme.background,
            body: Row(
              children: [
                // Sidebar with fixed width
                SizedBox(
                  width: 280,
                  child: DesktopSidebar(currentIndex: currentIndex),
                ),
                // Main content
                Expanded(
                  child: child,
                ),
              ],
            ),
          );
        } else {
          // Mobile layout with bottom navigation
          return Scaffold(
            backgroundColor: Theme.of(context).colorScheme.background,
            body: child,
            bottomNavigationBar: MainBottomNavigationBar(currentIndex: currentIndex),
          );
        }
      },
    );
  }
} 