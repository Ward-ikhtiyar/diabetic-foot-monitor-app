import 'package:bluetooth_projectt/app/constants/assets.dart';
import 'package:bluetooth_projectt/app/constants/common_sizes.dart';
import 'package:bluetooth_projectt/app/constants/text_styles.dart';
import 'package:bluetooth_projectt/features/scan_page/presentation/widgets/question_card.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class NoDeviceFound extends StatelessWidget {
  const NoDeviceFound({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child:
          Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Image.asset(
                    Assets.noDeviceFound,
                    width: 167.w,
                    height: 167.h,
                    fit: BoxFit.scaleDown,
                  ),
                  CommonSizes.vSmallSpace,
                  Text(
                    textAlign: TextAlign.center,
                    "We Couldn`t find a device",
                    style: AppTextStyles.veryboldHeader,
                  ),
                  CommonSizes.vSmallestSpace,
                  Text(
                    "Please follow the instructions listed below.",
                    style: AppTextStyles.lightSubtitle,
                  ),
                  CommonSizes.vSmallSpace,
                  QuestionCard(
                    index: 0,
                    question: "Is your Bluetooth on?",
                    icon: Icons.bluetooth,
                  ),
                  QuestionCard(
                    index: 1,
                    question: "Is the device charged?",
                    icon: Icons.battery_charging_full_rounded,
                  ),
                  QuestionCard(
                    index: 2,
                    question: "Is the device within 5 feet?",
                    icon: Icons.settings_input_antenna_outlined,
                  ),
                ],
              )
              .animate()
              .fade(duration: 300.ms)
              .slide(begin: Offset(0, 0.1), end: Offset(0, 0)),
    );
  }
}
