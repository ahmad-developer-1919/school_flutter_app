import 'package:flutter/material.dart';
import 'package:school/theme/app_theme.dart';

class ModernInfoCell extends StatelessWidget {
  final String title;
  final String value;
  final IconData? icon;
  final Color? iconColor;
  final VoidCallback? onTap;

  const ModernInfoCell({
    super.key,
    required this.title,
    required this.value,
    this.icon,
    this.iconColor,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
      decoration: AppTheme.getPremiumCardDecoration(context),
      child: ListTile(
        contentPadding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        leading: icon != null
            ? Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: (iconColor ?? AppTheme.getPrimary(context)).withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: Icon(
                  icon,
                  color: iconColor ?? AppTheme.getPrimary(context),
                  size: 20,
                ),
              )
            : null,
        title: Text(
          title,
          style: AppTheme.getBodyStyle(context).copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
        subtitle: Text(
          value,
          style: AppTheme.getCaptionStyle(context),
        ),
        onTap: onTap,
      ),
    );
  }
}

class CustomTextField extends StatelessWidget {
  final TextEditingController? controller;
  final String? labelText;
  final String? hintText;
  final IconData? prefixIcon;
  final bool obscureText;
  final VoidCallback? onTap;
  final Function(String)? onChanged;
  final String? Function(String?)? validator;

  const CustomTextField({
    super.key,
    this.controller,
    this.labelText,
    this.hintText,
    this.prefixIcon,
    this.obscureText = false,
    this.onTap,
    this.onChanged,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: AppTheme.getPremiumCardDecoration(context),
      child: TextFormField(
        controller: controller,
        obscureText: obscureText,
        onTap: onTap,
        onChanged: onChanged,
        validator: validator,
        style: AppTheme.getBodyStyle(context),
        decoration: InputDecoration(
          labelText: labelText,
          hintText: hintText,
          prefixIcon: prefixIcon != null ? Icon(prefixIcon, color: AppTheme.getPrimary(context)) : null,
          border: InputBorder.none,
          contentPadding: const EdgeInsets.all(16),
          labelStyle: AppTheme.getCaptionStyle(context),
          hintStyle: AppTheme.getCaptionStyle(context),
        ),
      ),
    );
  }
}
