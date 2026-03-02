import 'package:flutter/material.dart';

class CoustomElevatedButton extends StatelessWidget {
  final VoidCallback? onpressed;
  final Color? borderSideColor;
  final double? borderwidth;
  final Color? backgroundColor;
  final OutlinedBorder? shape;
  final double? elevation;
  final Size? minimumSize;
  final Widget? lable;
  final String? lableText;
  final IconData? iconName;
  final Widget? icon;
  const CoustomElevatedButton({
    super.key,
    this.onpressed,
    this.borderSideColor,
    this.borderwidth,
    this.backgroundColor,
    this.shape,
    this.elevation,
    this.minimumSize,
    this.lable,
    this.lableText,
    this.iconName,
    this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return ElevatedButton.icon(
      onPressed: onpressed ?? () {},
      style: ElevatedButton.styleFrom(
        side: BorderSide(
          color: borderSideColor ?? Colors.black,
          width: borderwidth ?? 3,
        ),
        backgroundColor: backgroundColor ?? Colors.white,
        shape:
            shape ??
            RoundedRectangleBorder(borderRadius: BorderRadius.circular(40)),
        elevation: elevation ?? 50,
        minimumSize: minimumSize ?? Size(340, 70),
      ),

      label:
          lable ??
          Text(
            lableText ?? 'data',
            style: TextStyle(
              color: Colors.black,
              fontSize: 30,
              fontWeight: FontWeight.bold,
            ),
          ),
      icon:
          icon ??
          Icon(
            iconName ?? Icons.login,
            color: Colors.black,
            size: 30,
            fontWeight: FontWeight.bold,
          ),
          
    );
  }
}
