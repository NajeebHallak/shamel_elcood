import 'package:al_attrash/core/router/app_page_name.dart';
import 'package:al_attrash/core/utils/consts.dart';
import 'package:al_attrash/core/wigets/custom_search_bar.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';

class StoreSearchSection extends StatelessWidget {
  const StoreSearchSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: Consts.kPadding,
      child: CustomSearchBar(
        hintText: 'البحث عن منتج في المتجر...',
        readOnly: true,
        onTap: () {
          context.push(AppPageName.searchPage);
        },
      ),
    );
  }
}
