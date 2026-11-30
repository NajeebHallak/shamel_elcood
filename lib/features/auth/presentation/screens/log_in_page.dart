import 'package:al_attrash/core/utils/server_locator_get_it.dart';
import 'package:al_attrash/features/auth/data/repository/auth_repo_impl.dart';
import 'package:al_attrash/features/auth/presentation/cubit/login/login_cubit.dart';
import 'package:al_attrash/features/auth/presentation/widgets/login_body.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LogInPage extends StatelessWidget {
  const LogInPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => LoginCubit(getIt.get<AuthRepoImpl>()),
      child: Scaffold(body: LoginBody()),
    );
  }
}
