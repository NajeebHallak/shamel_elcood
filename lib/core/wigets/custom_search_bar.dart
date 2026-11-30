import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:al_attrash/core/utils/app_text_style.dart';
import 'package:al_attrash/core/utils/consts.dart';
import 'package:flutter/material.dart';

class CustomSearchBar extends StatelessWidget {
  const CustomSearchBar({
    super.key,
    this.hintText = 'ابحث...',
    this.onChanged,
    this.onFilterTap,
    this.onTap,
    this.onSubmitted,
    this.controller,
    this.readOnly = false,
    this.autofocus = false,
    this.suffixIcon,
  });

  final String hintText;
  final TextEditingController? controller;
  final Function(String)? onChanged;
  final Function(String)? onSubmitted;
  final VoidCallback? onFilterTap;
  final VoidCallback? onTap;
  final bool readOnly;
  final bool autofocus;
  final Widget? suffixIcon;

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;
    return TextField(
      controller: controller,
      onChanged: onChanged,
      onSubmitted: onSubmitted,
      onTap: onTap,
      readOnly: readOnly,
      autofocus: autofocus,
      decoration: InputDecoration(
        hintText: hintText,
        hintStyle: AppTextStyle.textStylelabel(context),
        prefixIcon: Icon(Icons.search, color: colorScheme.primary),
        contentPadding: EdgeInsets.symmetric(
          horizontal: 16.rW,
          vertical: 14.rH,
        ),
        // إضافة حواف جذابة لشريط البحث
        border: OutlineInputBorder(
          borderRadius: Consts.kBorderRadius,
          borderSide: BorderSide(
            color: colorScheme.primary.withValues(alpha: 0.5),
            width: 1.rW,
          ),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: Consts.kBorderRadius,
          borderSide: BorderSide(
            color: colorScheme.primary.withValues(alpha: 0.3),
            width: 1.rW,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: Consts.kBorderRadius,
          borderSide: BorderSide(color: colorScheme.primary, width: 2.rW),
        ),
        suffixIcon: suffixIcon ??
            (onFilterTap != null
                ? GestureDetector(
                    onTap: onFilterTap,
                    child: Container(
                      margin: EdgeInsets.all(6.rW),
                      decoration: BoxDecoration(
                        color: colorScheme.primary,
                        borderRadius: AppRadius.kRadiusMedium12,
                      ),
                      child: Icon(
                        Icons.tune,
                        color: colorScheme.onPrimary,
                        size: Consts.kSizedIcon,
                      ),
                    ),
                  )
                : null),
      ),
    );
  }
}
