import 'package:flutter/material.dart';

import '../styles/app_colors.dart';
import '../styles/app_spacing.dart';

/// Reusable scaffold layout with common configurations
class AppLayout extends StatelessWidget {
  final Widget body;
  final String? title;
  final PreferredSizeWidget? appBar;
  final Widget? floatingActionButton;
  final Widget? bottomNavigationBar;
  final Widget? drawer;
  final bool showBackButton;
  final List<Widget>? actions;
  final Color? backgroundColor;
  final EdgeInsetsGeometry? padding;
  final bool safeArea;
  final bool resizeToAvoidBottomInset;

  const AppLayout({
    super.key,
    required this.body,
    this.title,
    this.appBar,
    this.floatingActionButton,
    this.bottomNavigationBar,
    this.drawer,
    this.showBackButton = true,
    this.actions,
    this.backgroundColor,
    this.padding,
    this.safeArea = true,
    this.resizeToAvoidBottomInset = true,
  });

  @override
  Widget build(BuildContext context) {
    Widget content = body;

    if (padding != null) {
      content = Padding(padding: padding!, child: content);
    }

    if (safeArea) {
      content = SafeArea(child: content);
    }

    return Scaffold(
      backgroundColor: backgroundColor ?? AppColors.background,
      appBar: appBar ?? _buildAppBar(context),
      body: content,
      floatingActionButton: floatingActionButton,
      bottomNavigationBar: bottomNavigationBar,
      drawer: drawer,
      resizeToAvoidBottomInset: resizeToAvoidBottomInset,
    );
  }

  PreferredSizeWidget? _buildAppBar(BuildContext context) {
    if (title == null) return null;

    return AppBar(
      title: Text(title!),
      automaticallyImplyLeading: showBackButton,
      actions: actions,
    );
  }
}

/// Simple padded container for screen content
class AppScreenPadding extends StatelessWidget {
  final Widget child;
  final double? horizontal;
  final double? vertical;

  const AppScreenPadding({
    super.key,
    required this.child,
    this.horizontal,
    this.vertical,
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsets.symmetric(
        horizontal: horizontal ?? AppSpacing.screenPadding,
        vertical: vertical ?? 0,
      ),
      child: child,
    );
  }
}

/// Centered content container
class AppCenteredContent extends StatelessWidget {
  final Widget child;
  final double? maxWidth;

  const AppCenteredContent({
    super.key,
    required this.child,
    this.maxWidth,
  });

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: BoxConstraints(
          maxWidth: maxWidth ?? 500,
        ),
        child: child,
      ),
    );
  }
}
