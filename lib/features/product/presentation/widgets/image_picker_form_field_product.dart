import 'dart:io';

import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:al_attrash/core/utils/app_text_style.dart';
import 'package:al_attrash/core/utils/consts.dart';
import 'package:flutter/material.dart';

class ProductImagePickerFormField extends StatelessWidget {
  final File? selectedImageFile;
  final String imageUrl;
  final bool isLoading;
  final VoidCallback onTap;

  const ProductImagePickerFormField({
    super.key,
    required this.selectedImageFile,
    required this.imageUrl,
    required this.isLoading,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text(
          'صورة المنتج',
          style: (AppTextStyle.textStyleTitleBold(
            context,
          )).copyWith(fontSize: 14.rW),
        ),
        AppGap.h8,
        FormField<String>(
          validator: (_) => selectedImageFile == null && imageUrl.trim().isEmpty
              ? 'يرجى اختيار صورة للمنتج'
              : null,
          builder: (formState) {
            return Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                GestureDetector(
                  onTap: isLoading ? null : onTap,
                  child: Container(
                    height: 140.rH,
                    width: double.infinity,
                    decoration: BoxDecoration(
                      color: colorScheme.surfaceContainerHighest.withValues(
                        alpha: 0.25,
                      ),
                      borderRadius: Consts.kBorderRadius,
                      border: Border.all(
                        color: formState.hasError
                            ? colorScheme.error
                            : colorScheme.outline.withValues(alpha: 0.2),
                      ),
                    ),
                    child: _buildImageContent(context, colorScheme),
                  ),
                ),
                if (formState.hasError) ...[
                  AppGap.h8,
                  Padding(
                    padding: EdgeInsets.symmetric(horizontal: 12.rW),
                    child: Text(
                      formState.errorText!,
                      style: AppTextStyle.textStyleRedColor(context),
                    ),
                  ),
                ],
              ],
            );
          },
        ),
      ],
    );
  }

  Widget _buildImageContent(BuildContext context, ColorScheme colorScheme) {
    if (selectedImageFile != null) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(16.rW),
        child: Image.file(selectedImageFile!, fit: BoxFit.cover),
      );
    }

    if (imageUrl.startsWith('http')) {
      return ClipRRect(
        borderRadius: BorderRadius.circular(16.rW),
        child: Image.network(
          imageUrl,
          fit: BoxFit.cover,
          errorBuilder: (_, __, ___) =>
              _buildPlaceholderImage(context, colorScheme),
        ),
      );
    }

    return _buildPlaceholderImage(context, colorScheme);
  }

  Widget _buildPlaceholderImage(BuildContext context, ColorScheme colorScheme) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          Icons.add_a_photo_outlined,
          size: 36.rW,
          color: colorScheme.primary,
        ),
        AppGap.h8,
        Text(
          'اضغط لاختيار صورة من المعرض',
          style: (AppTextStyle.textStyleTitleBold(
            context,
          )).copyWith(fontSize: 13.rW, color: colorScheme.outline),
        ),
      ],
    );
  }
}
