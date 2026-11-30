import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:al_attrash/core/utils/app_text_style.dart';
import 'package:flutter/material.dart';

class CategoryFormFields extends StatelessWidget {
  final TextEditingController nameController;
  final TextEditingController descController;
  final bool isLoading;

  const CategoryFormFields({
    super.key,
    required this.nameController,
    required this.descController,
    required this.isLoading,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // 🏷️ حقل اسم القسم
        _SectionTitle(title: 'اسم القسم', isRequired: true),
        AppGap.h8,
        TextFormField(
          controller: nameController,
          enabled: !isLoading,
          maxLength: 40,
          textInputAction: TextInputAction.next,
          validator: _validateCategoryName,
          style: AppTextStyle.textStyleTitleBold(
            context,
          ).copyWith(fontSize: 15.rW),
          decoration: _buildInputDecoration(
            context,
            hintText: 'مثال: ساعات فاخرة، مجوهرات، فروات...',
            icon: Icons.style_outlined,
          ),
        ),
        AppGap.h16,

        // 📝 حقل وصف القسم
        _SectionTitle(title: 'وصف القسم', isRequired: true),
        AppGap.h8,
        TextFormField(
          controller: descController,
          enabled: !isLoading,
          maxLines: 4,
          maxLength: 300,
          validator: _validateCategoryDescription,
          style: AppTextStyle.textStylelabel(context).copyWith(fontSize: 14.rW),
          decoration: _buildInputDecoration(
            context,
            hintText:
                'اكتب وصفاً شاملاً ومميزاً للمنتجات التي يضمها هذا القسم...',
            icon: Icons.article_outlined,
            isMultiline: true,
          ),
        ),
      ],
    );
  }

  InputDecoration _buildInputDecoration(
    BuildContext context, {
    required String hintText,
    required IconData icon,
    bool isMultiline = false,
  }) {
    final colorScheme = Theme.of(context).colorScheme;

    return InputDecoration(
      hintText: hintText,
      alignLabelWithHint: isMultiline,
      prefixIcon: isMultiline
          ? Padding(
              padding: EdgeInsets.only(bottom: 60.rH),
              child: Icon(icon, color: colorScheme.primary),
            )
          : Icon(icon, color: colorScheme.primary),
      filled: true,
      fillColor: colorScheme.surfaceContainerHighest.withValues(alpha: 0.25),
      contentPadding: EdgeInsets.symmetric(horizontal: 16.rW, vertical: 16.rH),
      border: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16.rW),
        borderSide: BorderSide.none,
      ),
      enabledBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16.rW),
        borderSide: BorderSide(
          color: colorScheme.outline.withValues(alpha: 0.2),
        ),
      ),
      focusedBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16.rW),
        borderSide: BorderSide(color: colorScheme.primary, width: 1.8),
      ),
      errorBorder: OutlineInputBorder(
        borderRadius: BorderRadius.circular(16.rW),
        borderSide: BorderSide(color: colorScheme.error),
      ),
    );
  }

  String? _validateCategoryName(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'يرجى إدخال اسم القسم';
    }
    final trimmed = value.trim();
    if (trimmed.length < 2) {
      return 'اسم القسم قصير جداً (حرفان على الأقل)';
    }
    if (trimmed.length > 40) {
      return 'اسم القسم طويل جداً (الحد الأقصى 40 حرفاً)';
    }
    return null;
  }

  String? _validateCategoryDescription(String? value) {
    if (value == null || value.trim().isEmpty) {
      return 'يرجى إدخال وصف للقسم';
    }
    final trimmed = value.trim();
    if (trimmed.length < 10) {
      return 'الوصف قصير جداً، أضف تفاصيل أكثر (10 حروف على الأقل)';
    }
    if (trimmed.length > 300) {
      return 'الوصف يتجاوز الحد المسموح به (300 حرف)';
    }
    return null;
  }
}

class _SectionTitle extends StatelessWidget {
  final String title;
  final bool isRequired;

  const _SectionTitle({required this.title, this.isRequired = false});

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Text(
          title,
          style: AppTextStyle.textStyleTitleBold(
            context,
          ).copyWith(fontSize: 14.rW),
        ),
        if (isRequired) ...[
          AppGap.w4,
          Text(
            '*',
            style: AppTextStyle.textStyleTitleBold(context).copyWith(
              color: Theme.of(context).colorScheme.error,
              fontSize: 14.rW,
            ),
          ),
        ],
      ],
    );
  }
}
