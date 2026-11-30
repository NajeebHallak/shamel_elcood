import 'package:al_attrash/core/services/cache_helper.dart';
import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:meta/meta.dart';

part 'theme_state.dart';

class ThemeCubit extends Cubit<ThemeState> {
  static const String _isLightMode = 'thme_mode';
  ThemeCubit() : super(ThemeInitial());

  bool isLight = CacheHelper.getData(key: _isLightMode) ?? false;
  void emitChangeTheme({required bool isLightMode}) async {
    if (isLightMode) {
      await CacheHelper.saveData(key: _isLightMode, value: isLightMode);
      isLight = isLightMode;
      emit(ThemeChange());
    } else {
      await CacheHelper.saveData(key: _isLightMode, value: isLightMode);
      isLight = isLightMode;
      emit(ThemeChange());
    }
  }
}
