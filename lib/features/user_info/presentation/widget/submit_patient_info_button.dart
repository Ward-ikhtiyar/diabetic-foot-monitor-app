import 'package:bluetooth_projectt/app/constants/constants.dart';
import 'package:bluetooth_projectt/app/routes/routes.dart';
import 'package:bluetooth_projectt/app/utils/preferences.dart';
import 'package:bluetooth_projectt/app/widgets/custom_button.dart';
import 'package:bluetooth_projectt/features/user_info/presentation/bloc/cubit/user_info_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SubmitPatientInfoButton extends StatelessWidget {
  const SubmitPatientInfoButton({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomButton(
      title: "Save & Continue",
      onTap: () async {
        await context.read<UserInfoCubit>().loginUser();
        final patientInfoExists = Prefs.getString(Constants.patientKey) != null;
        if (patientInfoExists) Navigator.pushNamed(context, Routes.homeScreen);
      },
    );
  }
}
