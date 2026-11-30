import 'package:al_attrash/core/localization/l10n/app_localizations.dart';
import 'package:al_attrash/core/utils/toast_helper.dart';
import 'package:al_attrash/core/wigets/custom_shimmer.dart';
import 'package:al_attrash/features/search/presentation/cubit/search_product/search_product_cubit.dart';
import 'package:al_attrash/features/search/presentation/widgets/search_prompt_widget.dart';
import 'package:al_attrash/features/search/presentation/widgets/search_results_widget.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BlocConsumerSearch extends StatelessWidget {
  const BlocConsumerSearch({
    super.key,
    required TextEditingController searchController,
  }) : _searchController = searchController;

  final TextEditingController _searchController;

  @override
  Widget build(BuildContext context) {
    return BlocConsumer<SearchProductCubit, SearchProductState>(
      listener: (context, state) {
        if (state is SearchProductFailure) {
          ToastHelper.showError(
            context,
            message: state.errMessage,
            l10n: AppLocalizations.of(context)!,
          );
        }
      },
      builder: (context, state) {
        if (state is SearchProductLoading) {
          return const CustomProductGridShimmer();
        } else if (state is SearchProductSuccess) {
          // إذا كان حقل البحث يحتوي على نص، نعرض نتائج البحث
          if (_searchController.text.trim().isNotEmpty) {
            return SearchResultsWidget(productModel: state.products);
          }
          // إذا كان حقل البحث فارغاً، نعرض واجهة الترحيب بالبحث الأنيقة
          return const SearchPromptWidget();
        } else if (state is SearchProductFailure) {
          return Center(
            child: Text(
              state.errMessage,
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
          );
        }

        return const SearchPromptWidget();
      },
    );
  }
}
