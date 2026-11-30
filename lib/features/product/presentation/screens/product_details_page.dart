import 'package:al_attrash/features/product/presentation/widgets/bloc_consumer_product_details_body.dart';
import 'package:al_attrash/features/product/presentation/widgets/product_details_app_bar.dart';
import 'package:flutter/material.dart';

class ProductDetailsPage extends StatelessWidget {
  const ProductDetailsPage({super.key});

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Scaffold(
      backgroundColor: colorScheme.surface,
      extendBodyBehindAppBar: true,
      appBar: const ProductDetailsAppBar(),
      body: const BlocConsumerProductDetailsBody(),
    );
  }
}
