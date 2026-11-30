import 'package:al_attrash/core/localization/l10n/app_localizations.dart';
import 'package:al_attrash/features/setting/presentation/cubit/theme_cubit/theme_cubit.dart';
import 'package:al_attrash/features/setting/presentation/widgets/floating_custom_button.dart';
import 'package:al_attrash/features/setting/presentation/widgets/selection_bottom_sheet_content.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ThemeFloatingCustomButton extends StatelessWidget {
  const ThemeFloatingCustomButton({super.key});

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context)!;
    return FloatingCustomButton(
      icon: Icons.bedtime,
      text: l10n.theme,
      onPressed: () {
        // نأخذ اللغة الحالية من الـ Cubit مباشرة كقيمة ابتدائية
        bool isLightMode = BlocProvider.of<ThemeCubit>(context).isLight;

        showModalBottomSheet(
          context: context,
          isScrollControlled: true,
          backgroundColor: Colors.transparent,
          builder: (sheetContext) {
            // 👈 StatefulBuilder يمنحنا setState خاصة بالـ Bottom Sheet فقط
            return StatefulBuilder(
              builder: (sheetContext, setSheetState) {
                return SelectionBottomSheetContent(
                  title: l10n.selectTheme,
                  chooseOne: l10n.lightMode,
                  isSelectedOne: isLightMode,
                  onTapOne: () {
                    if (!isLightMode) {
                      setSheetState(() {
                        // 👈 تحديث واجهة البوتوم شيت فوراً
                        isLightMode = true;
                      });
                    }
                  },
                  chooseTwo: l10n.darkMode,
                  isSelectedTwo: !isLightMode,
                  onTapTwo: () {
                    if (isLightMode) {
                      setSheetState(() {
                        // 👈 تحديث واجهة البوتوم شيت فوراً
                        isLightMode = false;
                      });
                    }
                  },
                  onConfirm: () {
                    BlocProvider.of<ThemeCubit>(
                      context,
                    ).emitChangeTheme(isLightMode: isLightMode);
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
    );
  }
}
