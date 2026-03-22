import 'package:bluetooth_projectt/app/constants/common_sizes.dart';
import 'package:bluetooth_projectt/app/constants/text_styles.dart';
import 'package:flutter/material.dart';

class BlueRequiredText extends StatelessWidget {
  const BlueRequiredText({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        Text("Bluetooth is Required", style: AppTextStyles.boldHeader),
        CommonSizes.vSmallestSpace5v,
        Text(
          textAlign: TextAlign.center,
          "Bluetooth must be enabled to connect to your diabetes tracker.",
          style: AppTextStyles.lightSubtitle,
        ),
      ],
    );
  }
}
