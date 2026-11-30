import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:al_attrash/core/localization/l10n/app_localizations.dart';
import 'package:al_attrash/core/utils/app_text_style.dart';
import 'package:flutter/material.dart';

class SearchPromptWidget extends StatelessWidget {
  const SearchPromptWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    final l10n = AppLocalizations.of(context);

    return Center(
      child: SingleChildScrollView(
        padding: EdgeInsets.symmetric(horizontal: 32.rW, vertical: 40.rH),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Container(
              padding: EdgeInsets.all(24.rW),
              decoration: BoxDecoration(
                color: colorScheme.primary.withValues(alpha: 0.08),
                shape: BoxShape.circle,
              ),
              child: Icon(
                Icons.search_rounded,
                size: 64.rW,
                color: colorScheme.primary,
              ),
            ),
            AppGap.h20,
            Text(
              l10n?.searchPromptTitle ?? 'ابحث في المتجر',
              style: AppTextStyle.textStyleTitleBold(context).copyWith(
                fontSize: 18.rSp,
              ),
              textAlign: TextAlign.center,
            ),
            AppGap.h8,
            Text(
              l10n?.searchPromptSubtitle ??
                  'اكتب اسم المنتج أو التصنيف للبدء بالبحث',
              style: AppTextStyle.textStylelabel(context).copyWith(
                color: colorScheme.onSurfaceVariant,
                height: 1.4,
              ),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      ),
    );
  }
}
