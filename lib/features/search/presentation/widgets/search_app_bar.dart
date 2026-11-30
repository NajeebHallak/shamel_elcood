import 'package:al_attrash/core/utils/app_text_style.dart' show AppTextStyle;
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class SearchAppBar extends AppBar {
  final BuildContext context;
  SearchAppBar({super.key, required this.context})
      : super(
          title: Text(
            'ابحث عن المنتج',
            style: AppTextStyle.textStyleTitleBold(context),
          ),
          centerTitle: true,
          leading: IconButton(
            icon: const Icon(Icons.arrow_back_ios),
            onPressed: () => context.pop(),
          ),
          backgroundColor: Colors.transparent,
          elevation: 0,
        );
}

// Alias for compatibility
typedef AppBatSearsh = SearchAppBar;
