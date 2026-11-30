import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:al_attrash/core/utils/app_text_style.dart';
import 'package:flutter/material.dart';

class AddEditAppBar extends AppBar {
  final ColorScheme colorScheme;
  final BuildContext context;
  final String text;

  AddEditAppBar({
    super.key,
    required this.colorScheme,
    required this.context,
    required this.text,
  }) : super(
          centerTitle: true,
          elevation: 0,
          scrolledUnderElevation: 0,
          backgroundColor: colorScheme.surface,
          title: Text(
            text,
            style: AppTextStyle.textStyleTitleBold(
              context,
            ).copyWith(fontSize: 18.rW, fontWeight: FontWeight.bold),
          ),
        );
}
