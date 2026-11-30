import 'package:al_attrash/core/utils/app_text_style.dart';
import 'package:flutter/material.dart';
import 'package:al_attrash/core/constants/app_responsive_constants.dart';

class MagicalButton extends StatelessWidget {
  final String text;
  final VoidCallback onPressed;

  const MagicalButton({super.key, required this.text, required this.onPressed});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      // Use 55 as it's standard for touch targets and looks beautiful inside the Glassmorphism container.
      // height: 55,
      child: ElevatedButton(
        style: ElevatedButton.styleFrom(
          backgroundColor: Theme.of(context).colorScheme.primary,
          foregroundColor: Theme.of(context).colorScheme.onPrimary,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(AppRadius.r20),
          ),
          elevation: 5,
          shadowColor: Colors.black54,
        ),
        onPressed: onPressed,
        child: Text(
          text,
          style: AppTextStyle.textStyleButtonTitle(
            context,
          ).copyWith(color: Theme.of(context).colorScheme.onPrimary),
        ),
      ),
    );
  }
}
