import 'package:bluetooth_projectt/app/constants/colors.dart';
import 'package:bluetooth_projectt/app/constants/common_sizes.dart';
import 'package:bluetooth_projectt/app/constants/decorations.dart';
import 'package:bluetooth_projectt/app/constants/text_styles.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

class CustomDropdown<T> extends StatelessWidget {
  const CustomDropdown({
    super.key,
    required this.values,
    this.selectedValue,
    required this.itemLabelBuilder,
    required this.onSelect,
    required this.hint,
    required this.title,
  });
  final List<T> values;
  final T? selectedValue;
  final String Function(T) itemLabelBuilder;
  final Function(T?) onSelect;
  final String hint;
  final String title;
  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisAlignment: MainAxisAlignment.start,
      children: [
        Text(title, style: AppTextStyles.textFieldTitle),
        CommonSizes.vSmallestSpace5v,
        Container(
          padding: EdgeInsets.symmetric(horizontal: 10.sp),
          width: double.infinity,
          height: 56.h,
          decoration: AppDecorations.greyBoxDec(),
          child: DropdownButtonHideUnderline(
            child: DropdownButton<T>(
              icon: Icon(
                Icons.keyboard_arrow_down_outlined,
                color: AppColors.subtitleGrey,
              ),
              hint: Text(hint, style: AppTextStyles.hintStyle),
              value: selectedValue,
              items: values
                  .map(
                    (v) => DropdownMenuItem<T>(
                      value: v,
                      child: Text(itemLabelBuilder(v)),
                    ),
                  )
                  .toList(),
              onChanged: (v) => onSelect(v),
            ),
          ),
        ),
      ],
    );
  }
}
