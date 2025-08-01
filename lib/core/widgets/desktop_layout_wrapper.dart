import 'package:flutter/material.dart';
import 'package:flutter/foundation.dart';
import 'dart:io';

class DesktopLayoutWrapper extends StatelessWidget {
  final Widget child;
  final bool showSidebar;
  final Widget? sidebar;
  final double minWidth;
  final double minHeight;

  const DesktopLayoutWrapper({
    super.key,
    required this.child,
    this.showSidebar = false,
    this.sidebar,
    this.minWidth = 1270,
    this.minHeight = 720,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isDesktop = constraints.maxWidth >= 1270;
        
        if (isDesktop && showSidebar && sidebar != null) {
          return Row(
            children: [
              // Sidebar
              Container(
                width: 280,
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.surface,
                  border: Border(
                    right: BorderSide(
                      color: Theme.of(context).colorScheme.outline.withOpacity(0.2),
                      width: 1,
                    ),
                  ),
                ),
                child: sidebar!,
              ),
              // Main content
              Expanded(
                child: Container(
                  color: Theme.of(context).colorScheme.background,
                  child: child,
                ),
              ),
            ],
          );
        } else {
          // Mobile layout or desktop without sidebar
          return Container(
            color: Theme.of(context).colorScheme.background,
            child: child,
          );
        }
      },
    );
  }
}

class ResponsiveBuilder extends StatelessWidget {
  final Widget Function(BuildContext context, bool isDesktop) builder;

  const ResponsiveBuilder({
    super.key,
    required this.builder,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isDesktop = constraints.maxWidth >= 1270;
        return builder(context, isDesktop);
      },
    );
  }
}

class AdaptiveScaffold extends StatelessWidget {
  final PreferredSizeWidget? appBar;
  final Widget? body;
  final Widget? bottomNavigationBar;
  final Widget? floatingActionButton;
  final Widget? drawer;
  final Widget? endDrawer;
  final Widget? sidebar;
  final bool showSidebar;
  final Color? backgroundColor;
  final bool? resizeToAvoidBottomInset;

  const AdaptiveScaffold({
    super.key,
    this.appBar,
    this.body,
    this.bottomNavigationBar,
    this.floatingActionButton,
    this.drawer,
    this.endDrawer,
    this.sidebar,
    this.showSidebar = false,
    this.backgroundColor,
    this.resizeToAvoidBottomInset,
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final isDesktop = constraints.maxWidth >= 1270;
        
        if (isDesktop && showSidebar && sidebar != null) {
          // Desktop layout with sidebar
          return Scaffold(
            backgroundColor: backgroundColor,
            body: Row(
              children: [
                // Sidebar
                Container(
                  width: 280,
                  decoration: BoxDecoration(
                    color: Theme.of(context).colorScheme.surface,
                    border: Border(
                      right: BorderSide(
                        color: Theme.of(context).colorScheme.outline.withOpacity(0.2),
                        width: 1,
                      ),
                    ),
                  ),
                  child: sidebar!,
                ),
                // Main content area
                Expanded(
                  child: Scaffold(
                    backgroundColor: backgroundColor,
                    appBar: appBar,
                    body: body,
                    floatingActionButton: floatingActionButton,
                    resizeToAvoidBottomInset: resizeToAvoidBottomInset,
                  ),
                ),
              ],
            ),
          );
        } else {
          // Mobile layout
          return Scaffold(
            backgroundColor: backgroundColor,
            appBar: appBar,
            body: body,
            bottomNavigationBar: bottomNavigationBar,
            floatingActionButton: floatingActionButton,
            drawer: drawer,
            endDrawer: endDrawer,
            resizeToAvoidBottomInset: resizeToAvoidBottomInset,
          );
        }
      },
    );
  }
} 