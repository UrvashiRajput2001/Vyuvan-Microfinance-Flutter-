import 'package:flutter/material.dart';

class CustomTextFormField extends StatelessWidget {
  final String hintText;
  final TextAlign textAlign;
  final TextEditingController controller;
  final TextInputType keyboardType;
  final Color textColor;
  final Color backgroundColor;
  final IconData? prefixIcon;
  final Widget? suffixIcon;
  final bool obscureText;
  final int maxLines;
  final int maxLength;
  final bool enabled;
  final String? Function(String?)? validator;

  const CustomTextFormField({
    Key? key,
    required this.hintText,
    required this.controller,
    required this.backgroundColor,
    required this.textColor,
    this.keyboardType = TextInputType.text,
    this.prefixIcon,
    this.suffixIcon,
    this.enabled = true,
    required this.textAlign,
    this.obscureText = false,
    this.maxLines = 1,
    this.maxLength = 0,
    this.validator,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.fromLTRB(0, 10, 0, 10),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(10),
      ),
      child: TextFormField(
        controller: controller,
        keyboardType: keyboardType,
        cursorColor: Colors.grey,
        textAlign: textAlign,
        enabled: enabled,
        obscureText: obscureText,
        maxLines: maxLines,
        maxLength: maxLength > 0 ? maxLength : null,
        validator: validator,
        style: TextStyle(color: textColor),
        decoration: InputDecoration(
          hintText: hintText,
          prefixIcon: prefixIcon != null ? Icon(prefixIcon, color: textColor) : null,
          suffixIcon: suffixIcon,
          hintStyle: TextStyle(
            color: textColor,
            fontWeight: FontWeight.normal,
            fontSize: 14,
          ),
          counterText: '',
          border: InputBorder.none,
          focusedBorder: InputBorder.none,
          enabledBorder: InputBorder.none,
          contentPadding: const EdgeInsets.symmetric(horizontal: 15, vertical: 15),
          errorStyle: TextStyle(color: Colors.red.shade200),
        ),
      ),
    );
  }
}
