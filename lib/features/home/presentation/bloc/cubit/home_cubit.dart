import 'package:bloc/bloc.dart';
import 'package:bluetooth_projectt/app/utils/loggers.dart';
import 'package:equatable/equatable.dart';

part 'home_state.dart';

class HomeCubit extends Cubit<HomeState> {
  HomeCubit() : super(HomeState());
  setNavIndex(int index) {
    printSuccess("we are selecting index $index");
    emit(state.copyWith(selectedIndex: index));
  }
}
