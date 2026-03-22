import 'package:bluetooth_projectt/app/constants/common_sizes.dart';
import 'package:bluetooth_projectt/app/resources/enums/diabetes_types_enums.dart';
import 'package:bluetooth_projectt/app/services/validators.dart';
import 'package:bluetooth_projectt/app/widgets/custom_dropdown.dart';
import 'package:bluetooth_projectt/app/widgets/custom_textField.dart';
import 'package:bluetooth_projectt/features/user_info/presentation/bloc/cubit/user_info_cubit.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ClinicalContext extends StatelessWidget {
  const ClinicalContext({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        BlocBuilder<UserInfoCubit, UserInfoState>(
          builder: (context, state) {
            return CustomDropdown<DiabetesTypes>(
              title: "Diabetes Type",
              values: DiabetesTypes.values,
              itemLabelBuilder: (dT) => dT.label,
              onSelect: (dT) =>
                  context.read<UserInfoCubit>().setDiseaseType(dT),
              hint: "Select diagnosis Type",
              selectedValue: state.selectedType,
            );
          },
        ),
        CommonSizes.vSmallerSpace,
        CustomTextfield(
          validator: (val) => AppValidators.phone(val),
          title: "Emergency Contact Number",
          hint: "+1 (555) 000-0000",
        ),
      ],
    );
  }
}
