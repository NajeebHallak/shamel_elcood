import 'package:al_attrash/core/utils/app_text_style.dart';
import 'package:flutter/material.dart';

class SignUpOrLogInPrompt extends StatelessWidget {
  final String firstText;
  final String secondText;
  final void Function()? onTap;
  const SignUpOrLogInPrompt({
    super.key,
    required this.firstText,
    required this.secondText,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Text(firstText, style: AppTextStyle.textStylelabel(context)),
        GestureDetector(
          onTap: onTap,
          child: Text(
            secondText,
            style: AppTextStyle.textStyleRedColor(context),
          ),
        ),
      ],
    );
  }
}
