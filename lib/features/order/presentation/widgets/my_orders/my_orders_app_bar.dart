import 'package:al_attrash/core/utils/app_text_style.dart';
import 'package:flutter/material.dart';

class MyOrdersAppBar extends AppBar {
  final BuildContext context;
  final String text;

  MyOrdersAppBar({
    super.key,
    required this.context,
    this.text = 'طلباتي',
  }) : super(
         title: Text(text, style: AppTextStyle.textStyleTitleBold(context)),
         centerTitle: true,
       );
}
