// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';

import 'package:study_assistant/core/utils/app_colors.dart';
import 'package:study_assistant/core/utils/app_styles.dart';

class CustomTextField extends StatelessWidget {
  final String? Function(String?)? validator;
  final String labelText;
  final IconData? prefixIcon;
  final String hintText;
  final bool obscureText;
  final IconData? suffixIcon;
  final void Function()? onSuffixPressed;
  final TextEditingController? controller;
  final void Function(String)? onChanged;

  const CustomTextField({
    super.key,
    this.validator,
    required this.labelText,
    this.prefixIcon,
    required this.hintText,
    this.obscureText = false,
    this.suffixIcon,
    this.onSuffixPressed,
    this.controller,
    this.onChanged,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(labelText, style: TextStyle(fontWeight: FontWeight.w500)),
        SizedBox(height: 4),
        TextFormField(
          onChanged: onChanged,
          controller: controller,
          obscureText: obscureText,
          validator: validator,
          decoration: InputDecoration(
            contentPadding: EdgeInsets.symmetric(vertical: 10, horizontal: 8),
            prefixIcon: prefixIcon != null
                ? Icon(prefixIcon, color: Colors.grey)
                : null,
            suffixIcon: suffixIcon != null
                ? IconButton(onPressed: onSuffixPressed, icon: Icon(suffixIcon))
                : null,
            disabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(color: Colors.grey, width: 0.5),
            ),
            enabledBorder: OutlineInputBorder(
              borderRadius: BorderRadius.circular(10),
              borderSide: BorderSide(color: Colors.grey, width: 0.5),
            ),
            fillColor: AppColors.cardLight,
            filled: true,
            border: OutlineInputBorder(borderRadius: BorderRadius.circular(10)),
            hintText: hintText,
            hintStyle: AppStyles.greySubTitle1.copyWith(fontSize: 15),
          ),
        ),
      ],
    );
  }
}
