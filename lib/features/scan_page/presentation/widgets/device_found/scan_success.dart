import 'package:bluetooth_projectt/app/constants/colors.dart';
import 'package:bluetooth_projectt/app/constants/common_sizes.dart';
import 'package:bluetooth_projectt/app/constants/text_styles.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class HeaderSection extends StatelessWidget {
  const HeaderSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CommonSizes.vBigSpace,
        Container(
          width: 60.w,
          height: 60.h,
          decoration: const BoxDecoration(
            color: AppColors.neonCyan,
            shape: BoxShape.circle,
          ),
          child: Icon(Icons.check, color: AppColors.appPrimary, size: 32.r),
        ),
        CommonSizes.vSmalleSpace,
        Text("Sole Care Found!", style: AppTextStyles.boldHeader),
        CommonSizes.vSmallestSpace,
        Text(
          "Your smart insoles have been successfully identified and are ready to pair.",
          style: AppTextStyles.lightSubtitle,
          textAlign: TextAlign.center,
        ),
        CommonSizes.vSmallSpace,
      ],
    );
  }
}
