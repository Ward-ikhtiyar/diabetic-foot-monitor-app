import 'package:bluetooth_projectt/app/constants/common_sizes.dart';
import 'package:bluetooth_projectt/app/services/validators.dart';
import 'package:bluetooth_projectt/app/widgets/custom_textField.dart';
import 'package:bluetooth_projectt/features/user_info/presentation/bloc/cubit/user_info_cubit.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class UserPersonalInfoFields extends StatelessWidget {
  const UserPersonalInfoFields({super.key});
  @override
  Widget build(BuildContext context) {
    final cubit = context.read<UserInfoCubit>();
    return Column(
      children: [
        CustomTextfield(
          controller: cubit.nameController,
          title: "Patient Name",
          hint: "Enter full legal name",
          validator: (val) => AppValidators.isEmpty(val),
        ),
        CommonSizes.vSmallerSpace,
        CustomTextfield(
          validator: (val) => AppValidators.number(val),
          controller: cubit.ageController,
          textInputType: TextInputType.numberWithOptions(),
          title: "Age",
          hint: "e.g. 45",
        ),
        CommonSizes.vSmallerSpace,
        CustomTextfield(
          validator: (val) => AppValidators.number(val),
          controller: cubit.weightController,
          textInputType: TextInputType.numberWithOptions(),
          title: "Weight (kg)",
          hint: "e.g. 78",
        ),
      ],
    );
  }
}
