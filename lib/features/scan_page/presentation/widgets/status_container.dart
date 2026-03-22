import 'package:bluetooth_projectt/app/constants/colors.dart';
import 'package:bluetooth_projectt/app/constants/common_sizes.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class StatusContainer extends StatelessWidget {
  final String text;
  final Color backgroundColor;
  final Color dotColor;
  final bool animateDot;
  final double? width;
  final double? height;
  final Color textColor;

  const StatusContainer({
    super.key,
    required this.text,
    this.backgroundColor = AppColors.appTertiary,
    this.dotColor = AppColors.appPrimary,
    this.animateDot = true,
    this.width,
    this.height,
    this.textColor = AppColors.appSecondaryDark,
  });

  @override
  Widget build(BuildContext context) {
    Widget dot = Container(
      width: 8,
      height: 8,
      decoration: BoxDecoration(color: dotColor, shape: BoxShape.circle),
    );

    if (animateDot) {
      dot = dot
          .animate(onPlay: (controller) => controller.repeat(count: 5))
          .scaleXY(begin: 1.0, end: 1.5, duration: const Duration(seconds: 2));
    }

    return Container(
      width: width ?? 225.w,
      height: height ?? 36.h,
      padding: EdgeInsets.symmetric(horizontal: 16.w),
      decoration: BoxDecoration(
        color: backgroundColor,
        borderRadius: BorderRadius.circular(16.r),
      ),
      child: Row(
        children: [
          dot,
          CommonSizes.hSmallestSpace,
          Expanded(
            child: FittedBox(
              fit: BoxFit.scaleDown,
              child: Text(
                text,
                style: TextStyle(color: textColor, fontWeight: FontWeight.w700),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
