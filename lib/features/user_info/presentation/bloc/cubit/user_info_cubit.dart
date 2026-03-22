import 'package:bloc/bloc.dart';
import 'package:bluetooth_projectt/app/constants/constants.dart';
import 'package:bluetooth_projectt/app/resources/enums/diabetes_types_enums.dart';
import 'package:bluetooth_projectt/app/utils/preferences.dart';
import 'package:bluetooth_projectt/features/user_info/data/models/patient_model.dart';
import 'package:equatable/equatable.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter_blue_plus/flutter_blue_plus.dart';

part 'user_info_state.dart';

class UserInfoCubit extends Cubit<UserInfoState> {
  UserInfoCubit() : super(UserInfoState());

  TextEditingController nameController = TextEditingController();
  TextEditingController ageController = TextEditingController();
  TextEditingController weightController = TextEditingController();
  TextEditingController emergencyContactController = TextEditingController();

  GlobalKey<FormState> formKey = GlobalKey<FormState>();

  setDevice(BluetoothDevice dev) {
    emit(state.copyWith(selectedDevice: dev));
  }

  Future<void> loginUser() async {
    if (formKey.currentState?.validate() == false) return;
    if (state.selectedType == null) return;
    final patient = PatientModel(
      fullName: nameController.text,
      age: int.tryParse(ageController.text) ?? 0,
      weight: int.tryParse(weightController.text) ?? 0,
      diabetesType: state.selectedType!,
      emergencyContact: emergencyContactController.text,
    );
    await Prefs.setString(Constants.patientKey, patient.toJson().toString());
  }

  void setDiseaseType(DiabetesTypes? type) {
    emit(state.copyWith(selectedType: type));
  }
}
