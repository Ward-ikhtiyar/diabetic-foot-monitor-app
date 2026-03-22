import 'package:bluetooth_projectt/app/constants/colors.dart';
import 'package:bluetooth_projectt/app/constants/common_sizes.dart';
import 'package:bluetooth_projectt/app/constants/text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class QuestionCard extends StatelessWidget {
  final int index;
  final String question;
  final IconData icon;
  final VoidCallback? onIconPressed;

  const QuestionCard({
    super.key,
    required this.index,
    required this.question,
    this.icon = Icons.delete,
    this.onIconPressed,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: EdgeInsets.symmetric(horizontal: 16.w, vertical: 8.h),
      elevation: 0,
      color: Colors.white,
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            Container(
              width: 32.w,
              height: 32.h,
              decoration: const BoxDecoration(
                color: AppColors.lightBlue,
                shape: BoxShape.circle,
              ),
              alignment: Alignment.center,
              child: Text(
                '${index + 1}',
                style: const TextStyle(
                  color: AppColors.appPrimary,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ),
            CommonSizes.hSmallestSpace,
            // Question text
            Expanded(
              child: Text(
                question,
                style: AppTextStyles.hintStyle.copyWith(
                  fontSize: 14.sp,
                  color: Colors.black,
                ),
              ),
            ),
            IconButton(
              icon: Icon(icon, color: AppColors.subtitleGrey),
              onPressed: onIconPressed,
            ),
          ],
        ),
      ),
    ).animate().shimmer();
  }
}
