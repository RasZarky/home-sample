import 'package:flutter/material.dart';

class PillWidget extends StatelessWidget {
  final Widget child;
  final Color backgroundColor;
  final Color? borderColor;
  final double borderWidth;
  final EdgeInsetsGeometry padding;
  final EdgeInsetsGeometry? margin;
  final bool hasElevation;
  final double elevation;
  final BorderRadiusGeometry? borderRadius;
  final bool clipContent;
  final double? maxWidth;
  final double? minWidth;
  final VoidCallback? onTap;
  final VoidCallback? onLongPress;
  final Gradient? gradient;
  final Widget? prefixIcon;
  final Widget? suffixIcon;
  final double iconSpacing;
  final AlignmentGeometry alignment;

  const PillWidget({
    super.key,
    required this.child,
    this.backgroundColor = Colors.blue,
    this.borderColor,
    this.borderWidth = 1.0,
    this.padding = const EdgeInsets.symmetric(horizontal: 8, vertical: 4),
    this.margin,
    this.hasElevation = false,
    this.elevation = 2.0,
    this.borderRadius,
    this.clipContent = true,
    this.maxWidth,
    this.minWidth,
    this.onTap,
    this.onLongPress,
    this.gradient,
    this.prefixIcon,
    this.suffixIcon,
    this.iconSpacing = 8.0,
    this.alignment = Alignment.center,
  });

  @override
  Widget build(BuildContext context) {
    Widget pillContainer = Container(
      constraints: BoxConstraints(
        maxWidth: maxWidth ?? double.infinity,
        minWidth: minWidth ?? 0.0,
      ),
      padding: padding,
      margin: margin,
      decoration: BoxDecoration(
        color: gradient != null ? null : backgroundColor,
        gradient: gradient,
        borderRadius: borderRadius ?? BorderRadius.circular(100),
        border: borderColor != null
            ? Border.all(
          color: borderColor!,
          width: borderWidth,
        )
            : null,
        boxShadow: hasElevation
            ? [
          BoxShadow(
            color: Colors.black.withAlpha(26),
            blurRadius: elevation,
            offset: const Offset(0, 1),
          ),
        ]
            : null,
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (prefixIcon != null) ...[
            prefixIcon!,
            SizedBox(width: iconSpacing),
          ],
          Flexible(
            child: Align(
              alignment: alignment,
              child: DefaultTextStyle.merge(
                style: TextStyle(
                  color: _calculateTextColor(backgroundColor),
                ),
                child: child,
              ),
            ),
          ),
          if (suffixIcon != null) ...[
            SizedBox(width: iconSpacing),
            suffixIcon!,
          ],
        ],
      ),
    );

    if (clipContent) {
      pillContainer = ClipRRect(
        borderRadius: borderRadius ?? BorderRadius.circular(100),
        child: pillContainer,
      );
    }

    if (onTap != null || onLongPress != null) {
      return MouseRegion(
        cursor: SystemMouseCursors.click,
        child: GestureDetector(
          onTap: onTap,
          onLongPress: onLongPress,
          child: pillContainer,
        ),
      );
    }

    return pillContainer;
  }

  Color _calculateTextColor(Color background) {
    final luminance = background.computeLuminance();

    return luminance > 0.5 ? Colors.black : Colors.white;
  }
}

extension PillWidgetExtensions on PillWidget {
  PillWidget outlined({Color? outlineColor}) {
    return PillWidget(
      backgroundColor: Colors.transparent,
      borderColor: outlineColor ?? backgroundColor,
      borderWidth: borderWidth,
      padding: padding,
      margin: margin,
      borderRadius: borderRadius,
      onTap: onTap,
      onLongPress: onLongPress,
      prefixIcon: prefixIcon,
      suffixIcon: suffixIcon,
      child: child,
    );
  }

  PillWidget get small {
    return PillWidget(
      backgroundColor: backgroundColor,
      borderColor: borderColor,
      borderWidth: borderWidth,
      padding: const EdgeInsets.symmetric(horizontal: 12.0, vertical: 4.0),
      margin: margin,
      borderRadius: borderRadius,
      onTap: onTap,
      onLongPress: onLongPress,
      prefixIcon: prefixIcon,
      suffixIcon: suffixIcon,
      child: child,
    );
  }

  PillWidget get large {
    return PillWidget(
      backgroundColor: backgroundColor,
      borderColor: borderColor,
      borderWidth: borderWidth,
      padding: const EdgeInsets.symmetric(horizontal: 24.0, vertical: 12.0),
      margin: margin,
      borderRadius: borderRadius,
      onTap: onTap,
      onLongPress: onLongPress,
      prefixIcon: prefixIcon,
      suffixIcon: suffixIcon,
      child: child,
    );
  }
}


class PillWidgetPresets {
  static PillWidget info({
    required Widget child,
    VoidCallback? onTap,
    Widget? prefixIcon,
    Widget? suffixIcon,
  }) {
    return PillWidget(
      backgroundColor: Colors.blue.shade100,
      borderColor: Colors.blue.shade300,
      onTap: onTap,
      prefixIcon: prefixIcon ?? const Icon(Icons.info, size: 16),
      child: child,
    );
  }

  static PillWidget success({
    required Widget child,
    VoidCallback? onTap,
    Widget? prefixIcon,
    Widget? suffixIcon,
  }) {
    return PillWidget(
      backgroundColor: Colors.green.shade100,
      borderColor: Colors.green.shade300,
      onTap: onTap,
      prefixIcon: prefixIcon ?? const Icon(Icons.check_circle, size: 16),
      child: child,
    );
  }

  static PillWidget warning({
    required Widget child,
    VoidCallback? onTap,
    Widget? prefixIcon,
    Widget? suffixIcon,
  }) {
    return PillWidget(
      backgroundColor: Colors.orange.shade100,
      borderColor: Colors.orange.shade300,
      onTap: onTap,
      prefixIcon: prefixIcon ?? const Icon(Icons.warning, size: 16),
      child: child,
    );
  }

  static PillWidget error({
    required Widget child,
    VoidCallback? onTap,
    Widget? prefixIcon,
    Widget? suffixIcon,
  }) {
    return PillWidget(
      backgroundColor: Colors.red.shade100,
      borderColor: Colors.red.shade300,
      onTap: onTap,
      prefixIcon: prefixIcon ?? const Icon(Icons.error, size: 16),
      child: child,
    );
  }

  static PillWidget tag({
    required Widget child,
    Color? color,
    VoidCallback? onTap,
  }) {
    return PillWidget(
      backgroundColor: Colors.transparent,
      borderColor: color ?? Colors.grey.shade400,
      padding: const EdgeInsets.symmetric(horizontal: 10.0, vertical: 3.0),
      borderWidth: 1.0,
      onTap: onTap,
      child: child,
    ).small;
  }
}
