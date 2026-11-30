import 'package:al_attrash/core/utils/app_text_style.dart';
import 'package:flutter/material.dart';

class OrderDetailsAppBar extends AppBar {
  final BuildContext context;
  OrderDetailsAppBar({super.key, required this.context})
    : super(
        title: Text(
          'تفاصيل طلبك',
          style: AppTextStyle.textStyleTitleBold(context),
        ),
        centerTitle: true,
        backgroundColor: Colors.transparent,
        elevation: 0,
        scrolledUnderElevation: 0,
      );
}
