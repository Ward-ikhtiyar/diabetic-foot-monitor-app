import 'package:bluetooth_projectt/app/constants/assets.dart';
import 'package:bluetooth_projectt/app/constants/colors.dart';
import 'package:bluetooth_projectt/app/constants/common_sizes.dart';
import 'package:bluetooth_projectt/app/constants/configs.dart';
import 'package:bluetooth_projectt/app/constants/text_styles.dart';
import 'package:bluetooth_projectt/app/ui/skaffold.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Skaffold(
      showBackground: false,
      body: SizedBox.expand(
        child: Container(
          decoration: _backgroundDec(),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Image.asset(Assets.appLogo, fit: BoxFit.cover),
              CommonSizes.vSmallestSpace,
              Text(
                AppConfigs.appName,
                style: AppTextStyles.veryboldHeader.copyWith(
                  color: AppColors.appPrimary,
                ),
              ),
              CommonSizes.vSmallestSpace,
              Text(
                "Because healthy soles step stronger.",
                style: AppTextStyles.lightSubtitle.copyWith(fontSize: 25.sp),
              ),
            ],
          ),
        ),
      ),
    );
  }

  BoxDecoration _backgroundDec() {
    return BoxDecoration(
      image: DecorationImage(
        image: AssetImage(Assets.splashBackground),
        fit: BoxFit.cover,
      ),
    );
  }
}
