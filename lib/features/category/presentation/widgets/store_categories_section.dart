import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:al_attrash/core/localization/l10n/app_localizations.dart';
import 'package:al_attrash/core/router/app_page_name.dart';
import 'package:al_attrash/features/category/data/model/category_model.dart';
import 'package:al_attrash/features/category/presentation/widgets/store_category_item.dart';
import 'package:al_attrash/features/main/presentation/cubit/main_layout_cubit.dart';
import 'package:al_attrash/features/product/presentation/cubit/featured_product/featured_product_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class StoreCategoriesSection extends StatefulWidget {
  final List<CategoryModel> categoryModel;
  final bool isHomeMode;

  const StoreCategoriesSection({
    super.key,
    required this.categoryModel,
    this.isHomeMode = false,
  });

  @override
  State<StoreCategoriesSection> createState() => _StoreCategoriesSectionState();
}

class _StoreCategoriesSectionState extends State<StoreCategoriesSection> {
  final ScrollController _scrollController = ScrollController();

  /// 🎨 الألوان الثابتة المتكررة دورياً لكل تصنيف
  static const List<Color> _categoryColors = [
    Color(0xFF2563EB), // العنصر 1: أزرق ملكي
    Color(0xFFD97706), // العنصر 2: ذهبي فاخر
    Color(0xFF0D9488), // العنصر 3: زمردي / تيل
    Color(0xFFE11D48), // العنصر 4: قرمزي / وردي أنيق
  ];

  @override
  void initState() {
    super.initState();
    // فقط في وضع المتجر نتأكد من تحميل المنتجات إن لم تكن محملة بعد
    if (!widget.isHomeMode) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        final productCubit = BlocProvider.of<FeaturedProductCubit>(context);
        if (productCubit.state is FeaturedProductInitial) {
          productCubit.getAllProducts();
        } else {
          _scrollToActiveCategory();
        }
      });
    }
  }

  @override
  void didUpdateWidget(covariant StoreCategoriesSection oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (!widget.isHomeMode) {
      WidgetsBinding.instance.addPostFrameCallback((_) {
        _scrollToActiveCategory();
      });
    }
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  /// تمرير شريط الأقسام ليكون القسم النشط في المنتصف دائماً
  void _scrollToActiveCategory() {
    if (!_scrollController.hasClients || widget.isHomeMode) return;

    final selectedCat = BlocProvider.of<FeaturedProductCubit>(
      context,
    ).selectedCategoryName;
    int activeIndex = 0;
    if (selectedCat != null && selectedCat.isNotEmpty) {
      final idx = widget.categoryModel.indexWhere(
        (c) => c.name.toLowerCase() == selectedCat.toLowerCase(),
      );
      if (idx != -1) {
        activeIndex = idx + 1; // 0 هو زر "الكل"
      }
    }

    final double itemTotalWidth = 135.rW + 12.rW;
    final double screenWidth = MediaQuery.of(context).size.width;
    double offset =
        (activeIndex * itemTotalWidth) -
        (screenWidth / 2) +
        (itemTotalWidth / 2);

    offset = offset.clamp(0.0, _scrollController.position.maxScrollExtent);
    _scrollController.animateTo(
      offset,
      duration: const Duration(milliseconds: 300),
      curve: Curves.fastOutSlowIn,
    );
  }

  void _onCategorySelected(int index, BuildContext context) {
    // 🏠 إذا كنا في وضع الصفحة الرئيسية (Home Mode):
    if (widget.isHomeMode) {
      final selectedCategory = widget.categoryModel[index];
      // 1️⃣ طلب منتجات القسم وتعيينه كقسم نشط في الكيوبت المشترك
      BlocProvider.of<FeaturedProductCubit>(
        context,
      ).getProduct(categoryName: selectedCategory.name);
      // 2️⃣ الانتقال فوراً لتاب المتجر
      BlocProvider.of<MainLayoutCubit>(context).emitChangePage(1);
      return;
    }

    // 🏬 إذا كنا في وضع المتجر (Store Mode):
    final cubit = BlocProvider.of<FeaturedProductCubit>(context);

    // إذا ضغط على نفس العنصر النشط مسبقاً، لا داعي لتكرار الطلب
    final currentCat = cubit.selectedCategoryName;
    if (index == 0 && (currentCat == null || currentCat.isEmpty)) {
      return;
    }
    if (index > 0 &&
        currentCat != null &&
        currentCat.toLowerCase() ==
            widget.categoryModel[index - 1].name.toLowerCase()) {
      return;
    }

    if (index == 0) {
      cubit.getAllProducts();
    } else {
      final selectedCategory = widget.categoryModel[index - 1];
      cubit.getProduct(categoryName: selectedCategory.name);
    }

    // تحريك القائمة الأفقية ليكون العنصر المختار في المنتصف
    final double itemTotalWidth = 135.rW + 12.rW;
    final double screenWidth = MediaQuery.of(context).size.width;
    double offset =
        (index * itemTotalWidth) - (screenWidth / 2) + (itemTotalWidth / 2);

    if (_scrollController.hasClients) {
      offset = offset.clamp(0.0, _scrollController.position.maxScrollExtent);
      _scrollController.animateTo(
        offset,
        duration: const Duration(milliseconds: 250),
        curve: Curves.fastOutSlowIn,
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    final l10n = AppLocalizations.of(context);

    // مراقبة الكيوبت المشترك لجعل التحديد حي ومتزامن بين كل الشاشات
    final productCubit = context.watch<FeaturedProductCubit>();
    final selectedCatName = productCubit.selectedCategoryName;

    int activeIndex = 0;
    if (selectedCatName != null && selectedCatName.isNotEmpty) {
      final idx = widget.categoryModel.indexWhere(
        (c) => c.name.toLowerCase() == selectedCatName.toLowerCase(),
      );
      if (idx != -1) {
        activeIndex = idx + 1;
      }
    }

    // في وضع المتجر نضيف زر "الكل" في البداية (+1)، وفي وضع الهوم نعرض الأقسام مباشرة
    final int totalItems = widget.isHomeMode
        ? widget.categoryModel.length
        : widget.categoryModel.length + 1;

    return SizedBox(
      height: 88.rH,
      child: ListView.builder(
        controller: _scrollController,
        scrollDirection: Axis.horizontal,
        physics: const BouncingScrollPhysics(),
        padding: EdgeInsets.symmetric(horizontal: 16.rW, vertical: 4.rH),
        itemCount: totalItems,
        itemBuilder: (context, index) {
          final bool isAllItem = !widget.isHomeMode && index == 0;

          final String categoryName;
          final Color accentColor;

          if (isAllItem) {
            categoryName = l10n?.allProducts ?? 'الكل';
            accentColor = Theme.of(context).colorScheme.primary;
          } else {
            final categoryIndex = widget.isHomeMode ? index : index - 1;
            categoryName = widget.categoryModel[categoryIndex].displayName;
            accentColor =
                _categoryColors[categoryIndex % _categoryColors.length];
          }

          final bool isSelected = !widget.isHomeMode && activeIndex == index;

          return StoreCategoryItem(
            categoryName: categoryName,
            accentColor: accentColor,
            isAll: isAllItem,
            isSelected: isSelected,
            onTap: () => _onCategorySelected(index, context),
            onDoubleTap: isAllItem
                ? null
                : () {
                    final categoryIndex = widget.isHomeMode ? index : index - 1;
                    final selectedCategory =
                        widget.categoryModel[categoryIndex];
                    GoRouter.of(context).push(
                      AppPageName.CategoryDetailsPage,
                      extra: selectedCategory.name,
                    );
                  },
          );
        },
      ),
    );
  }
}
