import 'package:flutter/material.dart';
import '../resources/color_manager.dart';

class CustomTextField extends StatelessWidget {
  final String hintText;
  final IconData? prefixIcon;
  final Widget? prefixWidget;
  final Widget? suffixIcon;
  final bool isPassword;
  final bool isSearch;
  final void Function(String controllerText)? onChanged;
  final TextEditingController? controller;
  final void Function(String query)? getController;
  final String? Function(String?)? validator;

  const CustomTextField({
    super.key,
    required this.hintText,
    this.prefixIcon,
    this.prefixWidget,
    this.suffixIcon,
    this.isPassword = false,
    this.isSearch = false,
    this.onChanged,
    this.controller,
    this.getController,
    this.validator,
  });

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      cursorColor: Colors.white,
      obscureText: isPassword,
      onChanged: onChanged,
      validator: validator,
      controller: controller,
      style: const TextStyle(color: ColorManager.white),
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: const TextStyle(color: ColorManager.grey),
        prefixIcon: prefixWidget ??
            (prefixIcon != null ? Icon(prefixIcon, color: ColorManager.white) : null),
        suffixIcon: suffixIcon,
        filled: true,
        fillColor: ColorManager.cardBackground,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide.none,
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide.none,
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: const BorderSide(color: ColorManager.primaryYellow, width: 1.5),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: const BorderSide(color: ColorManager.red, width: 1.5),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: const BorderSide(color: ColorManager.red, width: 1.5),
        ),
        errorStyle: const TextStyle(
          color: ColorManager.red,
          fontSize: 12,
        ),
      ),
    );
  }
}
