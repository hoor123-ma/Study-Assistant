// ignore_for_file: public_member_api_docs, sort_constructors_first
import 'package:flutter/material.dart';

import 'package:study_assistant/core/utils/app_colors.dart';
import 'package:study_assistant/core/utils/app_styles.dart';

class CustomPasswordField extends StatefulWidget {
  final String? Function(String?)? validator;
  final String labelText;
  final IconData? prefixIcon;
  final String hintText;
  final TextEditingController? controller;

  const CustomPasswordField({
    super.key,
    this.validator,
    required this.labelText,
    this.prefixIcon,
    required this.hintText,
    this.controller,
  });

  @override
  State<CustomPasswordField> createState() => _CustomPasswordFieldState();
}

class _CustomPasswordFieldState extends State<CustomPasswordField> {
  bool isPasswordHidden = true;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(widget.labelText, style: TextStyle(fontWeight: FontWeight.w500)),
        SizedBox(height: 4),
        TextFormField(
          controller: widget.controller,
          obscureText: isPasswordHidden,
          validator: widget.validator,
          decoration: InputDecoration(
            contentPadding: EdgeInsets.symmetric(vertical: 10, horizontal: 7),
            prefixIcon: Icon(widget.prefixIcon, color: Colors.grey),
            suffixIcon: GestureDetector(
              child: Icon(
                color: Colors.grey,
                size: 20,
                isPasswordHidden
                    ? Icons.visibility_outlined
                    : Icons.visibility_off_outlined,
              ),
              onTap: () {
                setState(() {
                  isPasswordHidden = !isPasswordHidden;
                });
              },
            ),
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
            hintText: widget.hintText,
            hintStyle: AppStyles.greySubTitle1.copyWith(fontSize: 15),
          ),
        ),
      ],
    );
  }
}
