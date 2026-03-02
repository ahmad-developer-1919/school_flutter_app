import 'package:flutter/material.dart';

class CoustomContainer extends StatelessWidget {
  final double width;
  final double? height;
  final Color? containerColor;
  final Gradient? gradient;
  final BorderRadiusGeometry? borderRadius;
  final Border? border;
  final List<BoxShadow>? boxShadow;
  final Widget? child;

  const CoustomContainer({
    super.key,
    required this.width,
    this.height,
    required this.containerColor,
    this.gradient,
    this.borderRadius,
    this.border,
    this.boxShadow,
    this.child,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: width,
      height: height,
      
      decoration: BoxDecoration(
        color: containerColor,
        gradient: gradient,
        borderRadius: borderRadius,
        border: border,
        boxShadow: boxShadow,
        
      ),

      child: child,
    );
  }
}
