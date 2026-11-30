import 'package:flutter/material.dart';

class HomeImagePage extends StatelessWidget {
  const HomeImagePage({super.key});

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.sizeOf(context).height;

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0, vertical: 8.0),
      child: ClipRRect(
        borderRadius: BorderRadius.circular(20.0), // حواف دائرية أنيقة
        child: Image.asset(
          'assets/images/image_project.png',
          width: double.infinity,
          height: screenHeight * 0.33, // ثلث ارتفاع الشاشة الأصلي والواضح
          fit: BoxFit.cover, // لتغطية المساحة بالكامل بأعلى وضوح وجمال
          errorBuilder: (context, error, stackTrace) => Container(
            width: double.infinity,
            height: screenHeight * 0.33,
            decoration: BoxDecoration(
              color: Theme.of(context).colorScheme.surfaceContainerHighest,
              borderRadius: BorderRadius.circular(20.0),
            ),
            child: Icon(
              Icons.storefront_rounded,
              size: 54.0,
              color: Theme.of(context).colorScheme.primary,
            ),
          ),
        ),
      ),
    );
  }
}
