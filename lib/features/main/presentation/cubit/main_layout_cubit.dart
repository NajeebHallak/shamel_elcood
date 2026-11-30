import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';

part 'main_layout_state.dart';

class MainLayoutCubit extends Cubit<MainLayoutState> {
  MainLayoutCubit() : super(MainLayoutInitial());
  int currentIndex = 0;

  void emitChangePage(int index) {
    if (currentIndex != index) {
      currentIndex = index;
      emit(MainLayoutChange(currentIndex: index));
    }
  }
}
