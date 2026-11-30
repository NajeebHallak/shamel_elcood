import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:al_attrash/core/router/app_page_name.dart';
import 'package:al_attrash/core/utils/confirm_delete_dialog.dart';
import 'package:al_attrash/features/product/data/model/product_model.dart';
import 'package:al_attrash/features/product/presentation/cubit/product_details/product_details_cubit.dart';
import 'package:al_attrash/features/product/presentation/widgets/product_bottom_action_row.dart';
import 'package:al_attrash/features/product/presentation/widgets/product_image_slider.dart';
import 'package:al_attrash/features/product/presentation/widgets/product_info_section.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

class ProductDetailsBody extends StatefulWidget {
  final ProductModel product;

  const ProductDetailsBody({super.key, required this.product});

  @override
  State<ProductDetailsBody> createState() => _ProductDetailsBodyState();
}

class _ProductDetailsBodyState extends State<ProductDetailsBody> {
  int _quantity = 1;

  void _onEditProduct() {
    GoRouter.of(
      context,
    ).pushReplacement(AppPageName.addEditProductPath, extra: widget.product);
  }

  void _onDeleteProduct() {
    ConfirmDeleteDialog.show(
      context,
      title: 'حذف المنتج',
      content:
          'هل أنت متأكد من رغبتك في حذف هذا المنتج؟ لا يمكن التراجع عن هذا الإجراء.',
      onConfirm: () {
        BlocProvider.of<ProductDetailsCubit>(
          context,
        ).deleteProduct(widget.product.productId);
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            physics: const BouncingScrollPhysics(),
            padding: EdgeInsets.zero,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                // 1️⃣ عرض صورة المنتج الحقيقية من الـ API
                ProductImageSlider(
                  imageUrl: widget.product.imageUrl,
                  heroTag: widget.product.imageUrl,
                ),

                // 2️⃣ تفاصيل وبيانات المنتج (الاسم، التصنيف، التقييم، السعر، الوصف)
                ProductInfoSection(product: widget.product),

                // 3️⃣ أزرار الإدارة (تعديل وحذف المنتج)
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 16.rW),
                  child: Row(
                    children: [
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: _onEditProduct,
                          icon: Icon(Icons.edit_outlined, size: 18.rW),
                          label: Text(
                            'تعديل المنتج',
                            style: TextStyle(fontSize: 13.rSp),
                          ),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: colorScheme.primary,
                            side: BorderSide(
                              color: colorScheme.primary.withValues(alpha: 0.5),
                            ),
                            padding: EdgeInsets.symmetric(vertical: 10.rH),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14.rW),
                            ),
                          ),
                        ),
                      ),
                      AppGap.w12,
                      Expanded(
                        child: OutlinedButton.icon(
                          onPressed: _onDeleteProduct,
                          icon: Icon(Icons.delete_outline_rounded, size: 18.rW),
                          label: Text(
                            'حذف المنتج',
                            style: TextStyle(fontSize: 13.rSp),
                          ),
                          style: OutlinedButton.styleFrom(
                            foregroundColor: colorScheme.error,
                            side: BorderSide(
                              color: colorScheme.error.withValues(alpha: 0.5),
                            ),
                            padding: EdgeInsets.symmetric(vertical: 10.rH),
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(14.rW),
                            ),
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
                AppGap.h24,
              ],
            ),
          ),
        ),

        // 4️⃣ الشريط السفلي: الإجمالي + التحكم بالكمية + زر الإضافة للسلة
        ProductBottomActionRow(
          product: widget.product,
          quantity: _quantity,
          onIncrement: () {
            setState(() {
              _quantity++;
            });
          },
          onDecrement: () {
            if (_quantity > 1) {
              setState(() {
                _quantity--;
              });
            }
          },
        ),
      ],
    );
  }
}
