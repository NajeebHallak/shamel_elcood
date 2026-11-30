import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:flutter/material.dart';

class StoreCategoryItem extends StatelessWidget {
  final String categoryName;
  final Color accentColor;
  final bool isSelected;
  final VoidCallback onTap;
  final VoidCallback? onDoubleTap;
  final bool isAll;

  const StoreCategoryItem({
    super.key,
    required this.categoryName,
    required this.accentColor,
    required this.isSelected,
    required this.onTap,
    this.onDoubleTap,
    this.isAll = false,
  });

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;
    final isDark = theme.brightness == Brightness.dark;

    final effectiveAccent = isAll ? colorScheme.primary : accentColor;

    return Padding(
      padding: EdgeInsets.symmetric(horizontal: 6.rW, vertical: 3.rH),
      child: Material(
        color: Colors.transparent,
        child: InkWell(
          onTap: onTap,
          onDoubleTap: onDoubleTap,
          borderRadius: BorderRadius.circular(18.rW),
          child: AnimatedContainer(
            duration: const Duration(milliseconds: 200),
            width: 135.rW,
            padding: EdgeInsets.symmetric(horizontal: 14.rW, vertical: 10.rH),
            decoration: BoxDecoration(
              gradient: LinearGradient(
                colors: isDark
                    ? [
                        isSelected
                            ? effectiveAccent.withValues(alpha: 0.35)
                            : effectiveAccent.withValues(alpha: 0.15),
                        isSelected
                            ? theme.colorScheme.surfaceContainerHighest
                            : theme.colorScheme.surface.withValues(alpha: 0.95),
                      ]
                    : [
                        isSelected
                            ? effectiveAccent.withValues(alpha: 0.22)
                            : effectiveAccent.withValues(alpha: 0.08),
                        isSelected
                            ? effectiveAccent.withValues(alpha: 0.08)
                            : Colors.white,
                      ],
                begin: Alignment.topLeft,
                end: Alignment.bottomRight,
              ),
              borderRadius: BorderRadius.circular(18.rW),
              border: Border.all(
                color: isSelected
                    ? effectiveAccent
                    : effectiveAccent.withValues(alpha: 0.30),
                width: isSelected ? 2.0 : 1.2,
              ),
              boxShadow: [
                BoxShadow(
                  color: isSelected
                      ? effectiveAccent.withValues(alpha: 0.35)
                      : effectiveAccent.withValues(alpha: 0.08),
                  blurRadius: isSelected ? 10 : 5,
                  offset: const Offset(0, 3),
                ),
              ],
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // 1️⃣ الصف العلوي: شريط لوني مميز + أيقونة توجيهية
                Row(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  children: [
                    // شريط لوني ناعم بألوان الفئة
                    Container(
                      width: isSelected ? 32.rW : 24.rW,
                      height: 5.rH,
                      decoration: BoxDecoration(
                        color: effectiveAccent,
                        borderRadius: BorderRadius.circular(3.rW),
                        boxShadow: [
                          BoxShadow(
                            color: effectiveAccent.withValues(alpha: 0.45),
                            blurRadius: 6,
                          ),
                        ],
                      ),
                    ),
                    // أيقونة
                    Container(
                      padding: EdgeInsets.all(4.rW),
                      decoration: BoxDecoration(
                        color: effectiveAccent.withValues(
                          alpha: isSelected ? 0.25 : 0.12,
                        ),
                        shape: BoxShape.circle,
                      ),
                      child: Icon(
                        isAll
                            ? Icons.grid_view_rounded
                            : Icons.arrow_outward_rounded,
                        size: 13.rW,
                        color: effectiveAccent,
                      ),
                    ),
                  ],
                ),

                // 2️⃣ اسم القسم بوضوح
                Text(
                  categoryName,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 13.5.rSp,
                    fontWeight: isSelected ? FontWeight.w800 : FontWeight.w700,
                    color: isSelected
                        ? (isDark ? Colors.white : effectiveAccent)
                        : theme.colorScheme.onSurface,
                    letterSpacing: -0.2,
                    height: 1.2,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
