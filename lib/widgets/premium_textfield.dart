import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

Widget buildPremiumTextField({
  required TextEditingController controller,
  required String label,
  required IconData icon,
  String? hint,
  bool isPassword = false,
  TextInputType inputType = TextInputType.text,
  bool onlyDigits = false,
  VoidCallback? putoassword,
  bool isPasswordVisible = false,
}) {
  final Color primaryColor = const Color(0xFF4F46E5);
  return TextFormField(
    controller: controller,
    obscureText: isPassword && !isPasswordVisible,
    keyboardType: inputType,
    textInputAction: TextInputAction.next,
    inputFormatters: onlyDigits ? [FilteringTextInputFormatter.digitsOnly] : [],
    style: const TextStyle(fontWeight: FontWeight.w500),
    validator: (value) {
      if (value == null || value.isEmpty) {
        return "Please enter $label";
      }
      return null;
    },
    decoration: InputDecoration(
      labelText: label,
      hintText: hint,
      hintStyle: TextStyle(color: Colors.grey.shade400, fontSize: 13),
      prefixIcon: Icon(icon, color: primaryColor),
      suffixIcon: isPassword
          ? IconButton(
              icon: Icon(
                isPasswordVisible ? Icons.visibility : Icons.visibility_off,
                color: Colors.grey,
              ),
              onPressed: putoassword,
            )
          : null,

      filled: true,
      fillColor: Colors.grey.shade50,
      contentPadding: const EdgeInsets.symmetric(vertical: 18, horizontal: 15),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: BorderSide(color: Colors.grey.shade200, width: 1.5),
      ),

      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: BorderSide(color: primaryColor, width: 2),
      ),

      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: const BorderSide(color: Colors.redAccent, width: 1.5),
      ),
      focusedErrorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(15),
        borderSide: const BorderSide(color: Colors.red, width: 2),
      ),
    ),
  );
}
