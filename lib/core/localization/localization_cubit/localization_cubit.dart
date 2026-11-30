import 'package:al_attrash/core/localization/localization_cubit/localization_state.dart';
import 'package:al_attrash/core/services/cache_helper.dart';
import 'package:bloc/bloc.dart';
import 'package:flutter/widgets.dart';

class LocalizationCubit extends Cubit<LocalizationState> {
  static const String _langKey = 'lokal_key';
  LocalizationCubit()
    : super(
        LocalizationState(Locale(CacheHelper.getData(key: _langKey) ?? 'ar')),
      );

  void changeLanguage(String languageCode) async {
    await CacheHelper.saveData(key: _langKey, value: languageCode);
    emit(LocalizationState(Locale(languageCode)));
  }

  void toggleLanguage() async {
    if (state.locale.languageCode == 'ar') {
      await CacheHelper.saveData(key: _langKey, value: 'en');
      changeLanguage('en');
    } else {
      await CacheHelper.saveData(key: _langKey, value: 'ar');
      changeLanguage('ar');
    }
  }
}
