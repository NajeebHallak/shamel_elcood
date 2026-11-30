import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:al_attrash/core/utils/app_text_style.dart';
import 'package:al_attrash/core/utils/consts.dart';
import 'package:flutter/material.dart';

class CustomTextFormField extends StatelessWidget {
  final String labelText;
  final String? hintText;
  final IconData? prefixIcon;
  final IconData? suffixIcon;
  final VoidCallback? onSuffixIconPressed;
  final TextEditingController? controller;
  final String? Function(String?)? validator;
  final bool obscureText;
  final TextInputType? keyboardType;
  final TextInputAction? textInputAction;
  final void Function(String)? onFieldSubmitted;

  const CustomTextFormField({
    super.key,
    required this.labelText,
    this.hintText,
    this.prefixIcon,
    this.suffixIcon,
    this.onSuffixIconPressed,
    this.controller,
    this.validator,
    this.obscureText = false,
    this.keyboardType,
    this.textInputAction,
    this.onFieldSubmitted,
  });

  @override
  Widget build(BuildContext context) {
    // جلب ألوان الثيم الافتراضية المحددة في التطبيق
    final colorScheme = Theme.of(context).colorScheme;

    // تصميم حواف ثابتة وموحدة للحالات المختلفة (العادية، عند التركيز، وعند الخطأ)
    final borderRadius = Consts.kBorderRadius;

    return TextFormField(
      controller: controller,
      validator: validator,
      obscureText: obscureText,
      keyboardType: keyboardType,
      textInputAction: textInputAction,
      onFieldSubmitted: onFieldSubmitted,

      // ألوان النص والمدخلات تأخذ ألوان الثيم تلقائياً
      decoration: InputDecoration(
        // 1. النص التوضيحي الذي يرتفع للأعلى تلقائياً عند التركيز أو الكتابة
        labelText: labelText,
        hintText: hintText,

        // ألوان النوت والنصوص التوضيحية تأخذ ألوان الثيم
        labelStyle: AppTextStyle.textStylelabel(context),
        floatingLabelStyle: TextStyle(
          color:
              colorScheme.primary, // يتلون بلون الثيم الرئيسي عند الصعود للأعلى
          fontWeight: FontWeight.bold,
        ),

        // 2. الأيقونات تتلون تلقائياً حسب الثيم
        prefixIcon: prefixIcon != null
            ? Icon(prefixIcon, color: colorScheme.primary)
            : null,
        suffixIcon: suffixIcon != null
            ? IconButton(
                icon: Icon(suffixIcon, color: colorScheme.primary),
                onPressed: onSuffixIconPressed,
              )
            : null,

        // 3. خلفية الحقل
        filled: true,
        fillColor: colorScheme.primaryContainer.withValues(alpha: 0.25),

        // 4. توحيد الحواف لمنع تغير شكل الحدود عند التركيز (Focus)
        enabledBorder: OutlineInputBorder(
          borderRadius: borderRadius,
          borderSide: BorderSide(
            color: colorScheme.primary.withValues(alpha: 0.3),
            width: 1.5.rW,
          ),
        ),
        focusedBorder: OutlineInputBorder(
          borderRadius: borderRadius,
          borderSide: BorderSide(
            color: colorScheme.primary.withValues(
              alpha: 0.3,
            ), // نفس الحدود بدون تغيير
            width: 1.5.rW,
          ),
        ),
        errorBorder: OutlineInputBorder(
          borderRadius: borderRadius,
          borderSide: BorderSide(color: colorScheme.error, width: 1.5.rW),
        ),
        focusedErrorBorder: OutlineInputBorder(
          borderRadius: borderRadius,
          borderSide: BorderSide(color: colorScheme.error, width: 1.5.rW),
        ),
      ),
    );
  }
}
