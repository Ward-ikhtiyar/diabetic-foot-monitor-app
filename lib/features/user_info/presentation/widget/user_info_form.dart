import 'package:bluetooth_projectt/app/constants/common_sizes.dart';
import 'package:bluetooth_projectt/app/widgets/custom_container.dart';
import 'package:bluetooth_projectt/features/user_info/presentation/bloc/cubit/user_info_cubit.dart';
import 'package:bluetooth_projectt/features/user_info/presentation/widget/agreement_text.dart';
import 'package:bluetooth_projectt/features/user_info/presentation/widget/clinical_context.dart';

import 'package:bluetooth_projectt/features/user_info/presentation/widget/form_section_title.dart';
import 'package:bluetooth_projectt/features/user_info/presentation/widget/submit_patient_info_button.dart';
import 'package:bluetooth_projectt/features/user_info/presentation/widget/user_personal_info_fields.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class UserInfoForm extends StatelessWidget {
  const UserInfoForm({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomContainer(
      child: Form(
        key: context.read<UserInfoCubit>().formKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            FormSectionTitle(text: "Patient Info"),
            CommonSizes.vSmallSpace,
            UserPersonalInfoFields(),
            CommonSizes.vSmallSpace,
            FormSectionTitle(text: "Clinical Context"),
            CommonSizes.vSmallSpace,
            ClinicalContext(),
            CommonSizes.vSmallSpace,
            SubmitPatientInfoButton(),
            CommonSizes.vSmallSpace,
            AgreementText(),
          ],
        ),
      ),
    );
  }
}
