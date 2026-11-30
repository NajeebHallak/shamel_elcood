import 'package:al_attrash/core/localization/l10n/app_localizations.dart';
import 'package:al_attrash/features/setting/presentation/widgets/bloc_builder_account.dart';
import 'package:al_attrash/features/setting/presentation/widgets/custom_account_app_bar.dart';
import 'package:flutter/material.dart';

class AccountPage extends StatelessWidget {
  const AccountPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        appBar: CustomAccountAppBar(
          context: context,
          text: AppLocalizations.of(context)!.accountInformation,
        ),
        body: const BlocBuilderAccount(),
      ),
    );
  }
}
