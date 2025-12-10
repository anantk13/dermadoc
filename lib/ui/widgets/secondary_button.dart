import 'package:flutter/material.dart';
import 'package:sih/ui/widgets/basic_card.dart';
import 'package:zoom_tap_animation/zoom_tap_animation.dart';

class SecondaryButton extends StatelessWidget {
  const SecondaryButton({
    this.onPressed,
    required this.child,
    this.padding,
    this.backgroundColor,
    super.key,
  });

  final Widget child;
  final Color? backgroundColor;
  final EdgeInsetsGeometry? padding;
  final VoidCallback? onPressed;

  @override
  Widget build(BuildContext context) {
    return ZoomTapAnimation(
      onTap: onPressed,
      child: BasicCard(
          backgroundColor: backgroundColor,
          padding: padding ?? (const EdgeInsets.all(16)),
          child: child),
    );
  }
}
