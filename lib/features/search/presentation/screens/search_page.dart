import 'package:al_attrash/features/search/presentation/widgets/search_app_bar.dart';
import 'package:al_attrash/features/search/presentation/widgets/search_body.dart';
import 'package:flutter/material.dart';

class SearchPage extends StatelessWidget {
  const SearchPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: SearchAppBar(context: context),
      body: const SearchBody(),
    );
  }
}
