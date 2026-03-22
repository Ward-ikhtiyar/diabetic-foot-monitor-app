part of 'user_info_cubit.dart';

class UserInfoState extends Equatable {
  const UserInfoState({
    this.isLoading = false,
    this.isError = false,
    this.selectedDevice,
    this.selectedType,
  });
  final BluetoothDevice? selectedDevice;
  final bool isLoading;
  final bool isError;
  final DiabetesTypes? selectedType;
  UserInfoState copyWith({
    BluetoothDevice? selectedDevice,
    bool? isLoading,
    bool? isError,
    DiabetesTypes? selectedType,
  }) {
    return UserInfoState(
      isLoading: isLoading ?? this.isLoading,
      isError: isError ?? this.isError,
      selectedType: selectedType ?? this.selectedType,
      selectedDevice: selectedDevice ?? this.selectedDevice,
    );
  }

  @override
  List<Object?> get props => [selectedDevice, isLoading, selectedType, isError];
}
