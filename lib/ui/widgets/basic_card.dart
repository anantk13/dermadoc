import 'package:flutter/material.dart';
import 'package:sih/ui/ui_constants.dart';
import 'package:smooth_corner/smooth_corner.dart';

class BasicCard extends StatelessWidget {
  const BasicCard(
      {required this.child, this.backgroundColor, this.padding, super.key});
  final Widget child;
  final Color? backgroundColor;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: padding ?? const EdgeInsets.all(16),
      alignment: Alignment.center,
      decoration: ShapeDecoration(
        shadows: [
          BoxShadow(
            color: Color.fromARGB(255, 185, 185, 185).withOpacity(0.3),
            blurRadius: 30,
            offset: const Offset(0, 10),
          ),
        ],
        shape: SmoothRectangleBorder(
          borderRadius: BorderRadius.circular(10),
          smoothness: radiusSmoothness,
        ),
        color: backgroundColor ?? bgColor.withOpacity(0.67),
      ),
      child: child,
    );
  }
}
