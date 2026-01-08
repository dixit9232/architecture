import 'package:flutter/material.dart';
import '../styles/app_colors.dart';

/// Loading indicator widget
/// Configurable loader with optional message
class AppLoader extends StatelessWidget {
  final String? message;
  final Color? color;
  final double size;
  final double strokeWidth;
  final bool overlay;

  const AppLoader({
    super.key,
    this.message,
    this.color,
    this.size = 40.0,
    this.strokeWidth = 3.0,
    this.overlay = false,
  });

  @override
  Widget build(BuildContext context) {
    final loader = Column(
      mainAxisSize: MainAxisSize.min,
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SizedBox(
          height: size,
          width: size,
          child: CircularProgressIndicator(
            strokeWidth: strokeWidth,
            valueColor: AlwaysStoppedAnimation<Color>(
              color ?? AppColors.primary,
            ),
          ),
        ),
        if (message != null) ...[
          const SizedBox(height: 16),
          Text(
            message!,
            style: Theme.of(context).textTheme.bodyMedium,
            textAlign: TextAlign.center,
          ),
        ],
      ],
    );

    if (overlay) {
      return Container(
        color: AppColors.overlay,
        child: Center(child: loader),
      );
    }

    return Center(child: loader);
  }
}
