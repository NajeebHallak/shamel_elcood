import 'package:al_attrash/core/utils/consts.dart';
import 'package:al_attrash/core/wigets/custom_search_bar.dart';
import 'package:al_attrash/features/search/presentation/cubit/search_product/search_product_cubit.dart';
import 'package:al_attrash/features/search/presentation/widgets/bloc_consumer_search.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SearchBody extends StatefulWidget {
  const SearchBody({super.key});

  @override
  State<SearchBody> createState() => _SearchBodyState();
}

class _SearchBodyState extends State<SearchBody> {
  late final TextEditingController _searchController;

  @override
  void initState() {
    super.initState();
    _searchController = TextEditingController();
  }

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  void _clearSearch() {
    _searchController.clear();
    setState(() {});
    BlocProvider.of<SearchProductCubit>(context).searchProducts('');
  }

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return SafeArea(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: Consts.kPadding,
            child: CustomSearchBar(
              controller: _searchController,
              hintText: 'ابحث عن اسم المنتج...',
              autofocus: true,
              suffixIcon: _searchController.text.isNotEmpty
                  ? IconButton(
                      icon: Icon(
                        Icons.clear_rounded,
                        color: colorScheme.onSurfaceVariant,
                      ),
                      onPressed: _clearSearch,
                    )
                  : null,
              onChanged: (query) {
                setState(() {});
                BlocProvider.of<SearchProductCubit>(
                  context,
                ).searchProducts(query);
              },
              onSubmitted: (query) {
                BlocProvider.of<SearchProductCubit>(
                  context,
                ).searchProducts(query);
              },
            ),
          ),
          Expanded(
            child: BlocConsumerSearch(searchController: _searchController),
          ),
        ],
      ),
    );
  }
}
