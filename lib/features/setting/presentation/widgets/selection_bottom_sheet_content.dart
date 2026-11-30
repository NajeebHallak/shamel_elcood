import 'package:al_attrash/core/localization/l10n/app_localizations.dart';
import 'package:al_attrash/core/utils/app_text_style.dart';
import 'package:al_attrash/core/utils/consts.dart';
import 'package:al_attrash/features/setting/presentation/widgets/app_selection_button.dart';
import 'package:al_attrash/core/wigets/custom_elevated_button.dart';
import 'package:flutter/material.dart';
import 'package:al_attrash/core/constants/app_responsive_constants.dart';

class SelectionBottomSheetContent extends StatelessWidget {
  final String title;
  final String chooseOne;
  final bool isSelectedOne;
  final VoidCallback onTapOne;
  final String chooseTwo;
  final bool isSelectedTwo;
  final VoidCallback onTapTwo;
  final VoidCallback onConfirm;

  const SelectionBottomSheetContent({
    super.key,
    required this.title,
    required this.chooseOne,
    required this.isSelectedOne,
    required this.onTapOne,
    required this.chooseTwo,
    required this.isSelectedTwo,
    required this.onTapTwo,
    required this.onConfirm,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Container(
      width: double.infinity,
      padding: Consts.kPadding,
      decoration: BoxDecoration(
        color: colorScheme.surface,
        borderRadius: BorderRadius.only(
          topLeft: Consts.kBorderCircularSheet,
          topRight: Consts.kBorderCircularSheet,
        ),
      ),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // Drag Handle Indicator
            Container(
              width: 45.rW,
              height: 4.rH,
              decoration: BoxDecoration(
                color: Colors.grey[300],
                borderRadius: BorderRadius.circular(2),
              ),
            ),
            AppGap.h20,

            // Title
            Text(title, style: AppTextStyle.textStyleTitleBold(context)),
            AppGap.h32,

            // Option 1
            AppSelectionButton(
              title: chooseOne,
              isSelected: isSelectedOne,
              onTap: onTapOne,
            ),
            AppGap.h32,

            // Option 2
            AppSelectionButton(
              title: chooseTwo,
              isSelected: isSelectedTwo,
              onTap: onTapTwo,
            ),
            SizedBox(height: 40.rH),

            // Confirm Button
            CustomElevatedButton(
              text: AppLocalizations.of(context)!.choose,
              onPressed: onConfirm,
              color: colorScheme.primary,
            ),
            SizedBox(height: 40.rH),
          ],
        ),
      ),
    );
  }
}
