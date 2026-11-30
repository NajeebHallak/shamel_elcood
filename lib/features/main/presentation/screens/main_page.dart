import 'package:al_attrash/features/main/presentation/cubit/main_layout_cubit.dart'
    show MainLayoutCubit;
import 'package:al_attrash/features/main/presentation/widgets/main_bloc_builder.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MainPage extends StatelessWidget {
  const MainPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => MainLayoutCubit(),
      child: MainBlocBuilder(),
    );
  }
}
