import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:al_attrash/core/router/app_page_name.dart';
import 'package:al_attrash/features/store/presentation/widgets/bottom_sheet_option_tile.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class StoreAdminFloatingButtonWidget extends StatelessWidget {
  const StoreAdminFloatingButtonWidget({super.key});

  void _showStoreAdminBottomSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      backgroundColor: Colors.transparent,
      isScrollControlled: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(AppRadius.r20),
        ),
      ),
      builder: (context) {
        final colorScheme = Theme.of(context).colorScheme;

        return Container(
          padding: EdgeInsets.symmetric(horizontal: 20.0.rW, vertical: 16.0.rH),
          decoration: BoxDecoration(
            color: colorScheme.surface,
            borderRadius: BorderRadius.vertical(
              top: Radius.circular(AppRadius.r20),
            ),
            border: Border.all(
              color: colorScheme.primary.withValues(alpha: 0.15),
              width: 1.0,
            ),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: 0.2),
                blurRadius: 16,
                offset: const Offset(0, -4),
              ),
            ],
          ),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              // 1️⃣ مقبض السحب الأنيق
              Container(
                width: 40.0.rW,
                height: 4.0.rH,
                margin: EdgeInsets.only(bottom: 16.0.rH),
                decoration: BoxDecoration(
                  color: colorScheme.outlineVariant,
                  borderRadius: AppRadius.kRadiusSmall8,
                ),
              ),

              // 2️⃣ الترويسة الرئيسية
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Container(
                    padding: EdgeInsets.all(8.0.rW),
                    decoration: BoxDecoration(
                      color: colorScheme.primaryContainer,
                      shape: BoxShape.circle,
                    ),
                    child: Icon(
                      Icons.manage_accounts_rounded,
                      color: colorScheme.primary,
                      size: 20.0.rSp,
                    ),
                  ),
                  10.0.wGap,
                  Text(
                    'لوحة إدارة المتجر',
                    style: TextStyle(
                      fontSize: 17.0.rSp,
                      fontWeight: FontWeight.bold,
                      color: colorScheme.onSurface,
                    ),
                  ),
                ],
              ),
              20.0.hGap,

              // 3️⃣ خيارات إدارة المتجر (متاحة للجميع بدون شروط)
              BottomSheetOptionTile(
                icon: Icons.grid_view_rounded,
                iconColor: colorScheme.tertiary,
                title: 'إضافة قسم جديد',
                subtitle: 'إضافة تصنيف جديد لتنظيم المنتجات',
                onTap: () {
                  Navigator.pop(context);
                  GoRouter.of(context).push(AppPageName.AddEditCategoryPage);
                },
              ),
              16.0.hGap,

              BottomSheetOptionTile(
                icon: Icons.add_shopping_cart_rounded,
                iconColor: colorScheme.primary,
                title: 'إضافة منتج جديد',
                subtitle: 'إضافة منتج جديد مع الصور والتفاصيل إلى المتجر',
                onTap: () {
                  Navigator.pop(context);
                  GoRouter.of(context).push(AppPageName.addEditProductPath);
                },
              ),
              12.0.hGap,
            ],
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return FloatingActionButton(
      heroTag: 'store_admin_fab',
      backgroundColor: colorScheme.primary,
      foregroundColor: colorScheme.onPrimary,
      elevation: 4.0,
      shape: const CircleBorder(),
      onPressed: () => _showStoreAdminBottomSheet(context),
      child: Icon(Icons.add_business_rounded, size: 26.0.rSp),
    );
  }
}
