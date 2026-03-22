import 'package:bluetooth_projectt/app/constants/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AppTextStyles {
  static TextStyle boldHeader = TextStyle(
    fontSize: 32.sp,
    fontWeight: FontWeight.w700,
  );
  static TextStyle boldBody = TextStyle(
    fontSize: 16.sp,
    fontWeight: FontWeight.w700,
  );
  static TextStyle veryboldHeader = TextStyle(
    fontSize: 32.sp,
    fontWeight: FontWeight.w900,
  );
  static TextStyle boldGrey = TextStyle(
    fontSize: 16.sp,
    fontWeight: FontWeight.w700,
    color: AppColors.subtitleGrey,
  );
  static TextStyle lightSubtitle = TextStyle(
    fontSize: 16.sp,
    fontWeight: FontWeight.w400,
    color: AppColors.subtitleGrey,
  );
  static TextStyle boldWhite = TextStyle(
    color: Colors.white,
    fontSize: 16.sp,
    fontWeight: FontWeight.w700,
  );
  static TextStyle appBarStyle = TextStyle(
    color: AppColors.appPrimary,
    fontSize: 18.sp,
    fontWeight: FontWeight.w900,
  );
  static TextStyle hintStyle = TextStyle(
    color: AppColors.hintColor,
    fontSize: 16.sp,
    fontWeight: FontWeight.w400,
  );
  static TextStyle textFieldTitle = TextStyle(
    fontSize: 14.sp,
    fontWeight: FontWeight.w600,
  );
  static TextStyle blueHeader = TextStyle(
    fontSize: 20.sp,
    fontWeight: FontWeight.w900,
    color: AppColors.appPrimary,
  );
}
