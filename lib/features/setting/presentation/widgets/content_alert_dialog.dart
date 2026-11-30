import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:al_attrash/core/localization/l10n/app_localizations.dart';
import 'package:al_attrash/features/setting/presentation/widgets/account_custom_text_form_field.dart';
import 'package:flutter/material.dart';

class ContentAlertDialog extends StatelessWidget {
  const ContentAlertDialog({
    super.key,
    required this.l10n,
    required this.nameController,
    required this.emailController,
  });

  final AppLocalizations l10n;
  final TextEditingController nameController;
  final TextEditingController emailController;

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        // 1️⃣ حقل تعديل الاسم
        AccountCustomTextFormField(
          labelText: l10n.theNameIs,
          hintText: l10n.theNameIs,
          controller: nameController,
          prefixIcon: Icons.person,
          validator: (value) {
            if (value == null || value.trim().isEmpty) {
              return l10n.pleaseEnterNumber;
            }
            return null;
          },
        ),
        AppGap.h16,

        // 2️⃣ حقل تعديل الايميل
        AccountCustomTextFormField(
          labelText: l10n.theEmailIs,
          hintText: l10n.theEmailIs,
          controller: emailController,
          keyboardType: TextInputType.emailAddress,
          prefixIcon: Icons.email,
          validator: (value) {
            final trimmedValue = value?.trim() ?? '';

            if (trimmedValue.isEmpty) {
              return l10n.pleaseEnterEmail;
            }

            if (!trimmedValue.endsWith('@gmail.com')) {
              return l10n.emailMustEndWithGmail;
            }

            return null;
          },
        ),
      ],
    );
  }
}
