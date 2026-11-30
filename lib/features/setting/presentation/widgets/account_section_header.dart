import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:al_attrash/core/utils/app_text_style.dart';
import 'package:flutter/material.dart';

class AccountSectionHeader extends StatelessWidget {
  final String title;
  final IconData icon;

  const AccountSectionHeader({
    super.key,
    required this.title,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    final colorScheme = Theme.of(context).colorScheme;

    return Row(
      children: [
        Container(
          padding: EdgeInsets.all(8.rW),
          decoration: BoxDecoration(
            color: colorScheme.primary.withValues(alpha: 0.12),
            borderRadius: BorderRadius.circular(10.rW),
          ),
          child: Icon(
            icon,
            size: 18.rSp,
            color: colorScheme.primary,
          ),
        ),
        SizedBox(width: 10.rW),
        Expanded(
          child: Text(
            title,
            style: AppTextStyle.textStyleTitleBold(context).copyWith(
              fontSize: 15.5.rSp,
              color: colorScheme.primary,
            ),
          ),
        ),
      ],
    );
  }
}
