import 'package:al_attrash/core/localization/l10n/app_localizations.dart';
import 'package:al_attrash/core/localization/localization_cubit/localization_cubit.dart';
import 'package:al_attrash/features/setting/presentation/widgets/floating_custom_button.dart';
import 'package:al_attrash/features/setting/presentation/widgets/selection_bottom_sheet_content.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LanguageFloatingCustomButton extends StatefulWidget {
  const LanguageFloatingCustomButton({super.key});

  @override
  State<LanguageFloatingCustomButton> createState() =>
      _LanguageFloatingCustomButtonState();
}

class _LanguageFloatingCustomButtonState
    extends State<LanguageFloatingCustomButton> {
  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context)!;
    return FloatingCustomButton(
      icon: Icons.language,
      onPressed: () {
        // نأخذ اللغة الحالية من الـ Cubit مباشرة كقيمة ابتدائية
        bool isArab =
            BlocProvider.of<LocalizationCubit>(
              context,
            ).state.locale.languageCode ==
            'ar';

        showModalBottomSheet(
          context: context,
          isScrollControlled: true,
          backgroundColor: Colors.transparent,
          builder: (sheetContext) {
            // 👈 StatefulBuilder يمنحنا setState خاصة بالـ Bottom Sheet فقط
            return StatefulBuilder(
              builder: (sheetContext, setSheetState) {
                return SelectionBottomSheetContent(
                  title: l10n.selectLanguage,
                  chooseOne: l10n.arabic,
                  isSelectedOne: isArab,
                  onTapOne: () {
                    if (!isArab) {
                      setSheetState(() {
                        // 👈 تحديث واجهة البوتوم شيت فوراً
                        isArab = true;
                      });
                    }
                  },
                  chooseTwo: l10n.english,
                  isSelectedTwo: !isArab,
                  onTapTwo: () {
                    if (isArab) {
                      setSheetState(() {
                        // 👈 تحديث واجهة البوتوم شيت فوراً
                        isArab = false;
                      });
                    }
                  },
                  onConfirm: () {
                    final languageCode = isArab ? 'ar' : 'en';
                    context.read<LocalizationCubit>().changeLanguage(
                      languageCode,
                    );
                    Navigator.pop(
                      sheetContext,
                    ); // إغلاق الـ Bottom Sheet بعد التعديل
                  },
                );
              },
            );
          },
        );
      },
      text: l10n.language,
    );
  }
}
