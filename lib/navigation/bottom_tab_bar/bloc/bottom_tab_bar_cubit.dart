import 'package:flutter_bloc/flutter_bloc.dart';

class BottomTabBarCubit extends Cubit<int> {
  BottomTabBarCubit() : super(0);
  void changeIndex(int index) {
    emit(index);
  }
}
