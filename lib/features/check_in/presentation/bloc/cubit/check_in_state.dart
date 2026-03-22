part of 'check_in_cubit.dart';

class CheckInState extends Equatable {
  final bool isBlueToothOn;

  const CheckInState({this.isBlueToothOn = false});

  CheckInState copyWith({bool? isBlueToothOn}) {
    return CheckInState(isBlueToothOn: isBlueToothOn ?? this.isBlueToothOn);
  }

  @override
  List<Object> get props => [isBlueToothOn];
}
