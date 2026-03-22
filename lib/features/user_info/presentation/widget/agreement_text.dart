import 'package:bluetooth_projectt/app/constants/colors.dart';
import 'package:bluetooth_projectt/app/constants/text_styles.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class AgreementText extends StatelessWidget {
  const AgreementText({super.key});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(
          textAlign: TextAlign.center,
          """By continuing, you agree to our Terms\nof Service and Privacy Policy regarding\nclinical data storage.""",
          style: AppTextStyles.lightSubtitle.copyWith(
            color: AppColors.subtitleGrey,
            fontSize: 13.sp,
          ),
        ),
      ],
    );
  }
}
