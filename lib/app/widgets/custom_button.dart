import 'package:bluetooth_projectt/app/constants/colors.dart';
import 'package:bluetooth_projectt/app/constants/text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    required this.title,
    required this.onTap,
    this.height,
    this.width,
    this.color,
    this.radius,
    this.isDisabled = false,
  });
  final String title;
  final Function onTap;
  final double? height;
  final double? width;
  final Color? color;
  final double? radius;
  final bool isDisabled;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: width ?? 342.w,
      height: height ?? 56.h,
      child: MaterialButton(
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(radius ?? 12.r),
        ),
        color: isDisabled ? AppColors.hintColor : color ?? AppColors.appPrimary,
        onPressed: () => onTap(),
        child: Text(
          title,
          style: AppTextStyles.boldWhite.copyWith(
            color: isDisabled ? AppColors.subtitleGrey : null,
          ),
        ),
      ),
    );
  }
}
