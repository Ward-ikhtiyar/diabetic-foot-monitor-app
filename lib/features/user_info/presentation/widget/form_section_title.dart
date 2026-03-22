import 'package:bluetooth_projectt/app/constants/text_styles.dart';
import 'package:flutter/cupertino.dart';

class FormSectionTitle extends StatelessWidget {
  const FormSectionTitle({super.key, required this.text});
  final String text;
  @override
  Widget build(BuildContext context) {
    return Text(text, style: AppTextStyles.blueHeader);
  }
}
