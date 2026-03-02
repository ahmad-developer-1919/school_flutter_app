import 'dart:ui';
import 'package:flutter/material.dart';

class CoustomContainerButton extends StatelessWidget {
  final VoidCallback? ontap;
  final double width;
  final double height;
  final Widget? child;
  final String? message;
  final BoxDecoration? decoration;

  const CoustomContainerButton({
    super.key,
    this.ontap,
    required this.width,
    required this.height,
    this.child,
    this.message,
    this.decoration,
  });

  @override
  Widget build(BuildContext context) {
    final effectiveDecoration =
        decoration ??
        BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(24),
        );

    return Container(
      width: width,
      height: height,

      margin: const EdgeInsets.symmetric(vertical: 8, horizontal: 4),
      decoration: effectiveDecoration,
      child: ClipRRect(
        borderRadius: BorderRadius.circular(24),
        child: BackdropFilter(
          filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
          child: Tooltip(
            message: message ?? "",
            child: Material(
              color: Colors.transparent,
              child: InkWell(
                onTap: ontap ?? () {},
                splashColor: Colors.white.withValues(alpha: 0.1),
                highlightColor: Colors.white.withValues(alpha: 0.05),
                child: Center(child: child),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
