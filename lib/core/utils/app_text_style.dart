import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:flutter/material.dart';

class AppTextStyle {
  static TextStyle textStyleRedColor(BuildContext context) => TextStyle(
    fontSize: 10.rSp,
    color: Theme.of(context).colorScheme.secondary,
    fontWeight: FontWeight.bold,
  );

  static TextStyle textStyleTitleBold(BuildContext context) => TextStyle(
    fontFamily: 'ArefRuqaa',
    fontSize: 20.rSp,
    fontWeight: FontWeight.bold,
    color: Theme.of(context).colorScheme.onSurface,
  );

  static TextStyle textStyleTitle(BuildContext context) => TextStyle(
    fontFamily: 'ArefRuqaa',
    fontSize: 16.rSp,
    color: Theme.of(context).colorScheme.onSurface,
  );

  // نص توضيحي فرعي (Label)
  static TextStyle textStylelabel(BuildContext context) => TextStyle(
    fontSize: 12.rSp,
    color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.6),
  );

  // نص فرعي (SubTitle)
  static TextStyle textStyleSubTitle(BuildContext context) => TextStyle(
    fontSize: 13.rSp,
    color: Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.7),
  );

  // نص الأزرار
  static TextStyle textStyleButtonTitle(BuildContext context) => TextStyle(
    fontSize: 14.rSp,
    fontWeight: FontWeight.bold,
    color: Theme.of(context).colorScheme.onPrimary,
  );

  static TextStyle textStyleButton(BuildContext context) => TextStyle(
    fontSize: 14.rSp,
    fontWeight: FontWeight.bold,
    color: Theme.of(context).colorScheme.onPrimaryContainer,
  );

  static TextStyle textStyleInLogInSignUpTitle(BuildContext context) =>
      TextStyle(
        fontSize: 28.rSp,
        fontWeight: FontWeight.bold,
        color: Colors.white,
        shadows: const [
          Shadow(color: Colors.black45, blurRadius: 10, offset: Offset(0, 4)),
        ],
      );

  static TextStyle textStyleInLogInSignUp(BuildContext context) =>
      TextStyle(fontSize: 16.rSp, color: Colors.white.withValues(alpha: 0.8));
}
