// import 'package:al_attrash/features/home/presentation/screens/home_page.dart';
// import 'package:al_attrash/features/main/presentation/cubit/main_layout_cubit.dart';
// import 'package:al_attrash/features/setting/presentation/screens/settings_page.dart';
// import 'package:flutter/material.dart';
// import 'package:flutter_bloc/flutter_bloc.dart';
// import 'package:al_attrash/features/store/presentation/screens/store_page.dart';
// import 'package:al_attrash/features/order/presentation/screens/cart_page.dart';
// import 'package:al_attrash/features/favorites/presentation/screens/favorites_page.dart';

// class MainBody extends StatelessWidget {
//   final PageController pageController;
//   // final bool isTapNavigating;
//   const MainBody({
//     super.key,
//     required this.pageController,
//     // required this.isTapNavigating,
//   });

//   @override
//   Widget build(BuildContext context) {
//     // 🌟 قائمة الصفحات الخمس
//     final List<Widget> pages = const [
//       Center(child: HomePage()), // 1. الرئيسية
//       StorePage(), // 2. المتاجر
//       CartPage(), // 3. السلة
//       FavoritesPage(), // 4. المفضلة
//       SettingsPage(), // 5. الإعدادات
//     ];
//     return PageView(
//       controller: pageController,
//       // 👈 هذه هي الخاصية التي تمنع السحب بالأصبع نهائياً!
//       physics: const NeverScrollableScrollPhysics(),
//       // onPageChanged: (index) {
//       //   final cubit = BlocProvider.of<MainLayoutCubit>(context);
//       //   // 👈 الفحص الذهبي: نرسل للـ Cubit فقط إذا كان التغيير قادماً من السحب باليد (Swipe)
//       //   if (cubit.currentIndex != index) {
//       //     cubit.emitChangePage(index);
//       //   }
//       // },
//       children: pages,
//     );
//   }
// }
