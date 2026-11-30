import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:al_attrash/core/localization/l10n/app_localizations.dart';
import 'package:al_attrash/core/utils/consts.dart';
import 'package:al_attrash/features/main/presentation/cubit/main_layout_cubit.dart';
import 'package:al_attrash/features/order/presentation/cubit/cart/cart_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CustomBottomNavigationBar extends StatelessWidget {
  final void Function(int) onTap;

  const CustomBottomNavigationBar({super.key, required this.onTap});

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context)!;
    final theme = Theme.of(context);
    final colorScheme = theme.colorScheme;

    // مراقبة الصفحة النشطة
    final selectedIndex = context.watch<MainLayoutCubit>().currentIndex;

    // 🛒 مراقبة السلة لمعرفة عدد العناصر فورياً وبطريقة تفاعلية
    final int cartItemsCount = context.watch<CartCubit>().totalItemsCount;

    return BottomNavigationBar(
      currentIndex: selectedIndex,
      onTap: onTap,
      type: BottomNavigationBarType.fixed,
      backgroundColor: colorScheme.surface,

      // 🎨 الألوان من الثيم
      selectedItemColor: colorScheme.primary,
      unselectedItemColor: colorScheme.onSurfaceVariant.withValues(alpha: 0.6),

      // 🔍 التحكم في أحجام النصوص
      showSelectedLabels: true,
      showUnselectedLabels: true,
      selectedFontSize: 13.rSp,
      unselectedFontSize: 10.rSp,

      // 🔍 التحكم في حجم الأيقونات
      selectedIconTheme: IconThemeData(size: Consts.kSizedIconTitle),
      unselectedIconTheme: IconThemeData(size: Consts.kSizedIcon),

      items: [
        // 1. الرئيسية
        BottomNavigationBarItem(
          icon: const Icon(Icons.home_outlined),
          activeIcon: const Icon(Icons.home_rounded),
          label: l10n.home,
        ),

        // 2. المتاجر
        BottomNavigationBarItem(
          icon: const Icon(Icons.storefront_outlined),
          activeIcon: const Icon(Icons.storefront_rounded),
          label: l10n.stores,
        ),

        // 3. السلة مع Badge احترافي لعرض عدد العناصر
        BottomNavigationBarItem(
          icon: _buildCartBadge(
            icon: Icons.shopping_cart_outlined,
            count: cartItemsCount,
            colorScheme: colorScheme,
            isSelected: false,
          ),
          activeIcon: _buildCartBadge(
            icon: Icons.shopping_cart_rounded,
            count: cartItemsCount,
            colorScheme: colorScheme,
            isSelected: true,
          ),
          label: l10n.cart,
        ),

        // 4. المفضلة
        BottomNavigationBarItem(
          icon: const Icon(Icons.favorite_outline_rounded),
          activeIcon: const Icon(Icons.favorite_rounded),
          label: l10n.favorites,
        ),

        // 5. الإعدادات
        BottomNavigationBarItem(
          icon: const Icon(Icons.settings_outlined),
          activeIcon: const Icon(Icons.settings_rounded),
          label: l10n.settings,
        ),
      ],
    );
  }

  /// 🌟 ويدجت شارة السلة التفاعلية (Cart Badge)
  Widget _buildCartBadge({
    required IconData icon,
    required int count,
    required ColorScheme colorScheme,
    required bool isSelected,
  }) {
    return Badge(
      isLabelVisible: count > 0,
      backgroundColor: colorScheme.error,
      textColor: colorScheme.onError,
      padding: EdgeInsets.symmetric(horizontal: 5.rW),
      alignment: AlignmentDirectional.topEnd,
      offset: Offset(4.rW, -4.rH),
      label: Text(
        count > 99 ? '99+' : '$count',
        style: TextStyle(
          fontSize: 10.rSp,
          fontWeight: FontWeight.w800,
          color: colorScheme.onError,
          height: 1.1,
        ),
      ),
      child: Icon(icon),
    );
  }
}
