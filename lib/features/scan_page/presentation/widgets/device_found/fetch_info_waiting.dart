import 'package:bluetooth_projectt/app/constants/common_sizes.dart';
import 'package:bluetooth_projectt/app/constants/text_styles.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class FetchInfoWaiting extends StatelessWidget {
  const FetchInfoWaiting({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CircularProgressIndicator(),
        CommonSizes.vSmallestSpace5v,
        Text("Fetching device Info...", style: AppTextStyles.boldBody),
      ],
    );
  }
}
