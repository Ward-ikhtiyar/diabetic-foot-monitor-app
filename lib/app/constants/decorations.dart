import 'package:bluetooth_projectt/app/constants/colors.dart';
import 'package:bluetooth_projectt/app/constants/text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppDecorations {
  static InputDecoration inputDec(String hint) {
    final border = OutlineInputBorder(
      borderSide: BorderSide(color: Colors.transparent),
      borderRadius: BorderRadius.circular(12.r),
    );
    return InputDecoration(
      filled: true,
      fillColor: AppColors.textFieldBg,
      focusedBorder: border,
      enabledBorder: border,
      hint: Text(hint, style: AppTextStyles.hintStyle),
    );
  }

  static BoxDecoration greyBoxDec() {
    return BoxDecoration(
      borderRadius: BorderRadius.circular(12.r),
      color: AppColors.textFieldBg,
    );
  }
}
