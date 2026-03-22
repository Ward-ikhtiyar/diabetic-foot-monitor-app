import 'package:bluetooth_projectt/app/constants/common_sizes.dart';
import 'package:bluetooth_projectt/app/constants/decorations.dart';
import 'package:bluetooth_projectt/app/constants/text_styles.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class CustomTextfield extends StatelessWidget {
  const CustomTextfield({
    super.key,
    required this.title,
    this.controller,
    required this.hint,
    this.textInputType = TextInputType.text,
    this.validator,
  });
  final String title;
  final String hint;
  final TextEditingController? controller;
  final TextInputType textInputType;
  final String? Function(String)? validator;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Text(title, style: AppTextStyles.textFieldTitle),
        CommonSizes.vSmallestSpace5v,
        TextFormField(
          validator: validator != null ? (v) => validator!(v ?? "") : null,
          keyboardType: textInputType,
          decoration: AppDecorations.inputDec(hint),
          controller: controller,
        ),
      ],
    );
  }
}
