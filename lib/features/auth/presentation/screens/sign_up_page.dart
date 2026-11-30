import 'package:al_attrash/core/utils/server_locator_get_it.dart';
import 'package:al_attrash/features/auth/data/repository/auth_repo_impl.dart';
import 'package:al_attrash/features/auth/presentation/cubit/sign_up/sign_up_cubit.dart';
import 'package:al_attrash/features/auth/presentation/widgets/sign_up_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignUpPage extends StatelessWidget {
  const SignUpPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => SignUpCubit(getIt.get<AuthRepoImpl>()),
      child: SignUpBody(),
    );
  }
}
