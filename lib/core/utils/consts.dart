import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:flutter/material.dart'
    show BorderRadius, EdgeInsetsGeometry, Radius;

class Consts {
  static BorderRadius kBorderRadius = AppRadius.kRadiusLarge16;
  static Radius kBorderCircularSheet = const Radius.circular(16.0);
  static EdgeInsetsGeometry kPadding = EdgeInsetsGeometry.all(16.rW);
  static double kSizedIcon = 21.rW;
  static double kSizedIconTitle = 30.rW;
  static double kHeightButtonsTitle = 55.rH;
  static double kHeightButtons = 45.rH;
  static String kPasswordKye = 'passwor_key';
  static String kEmailKye = 'email_key';
  static String kNameKye = 'name_key';
  static String kTheUserId = 'kTheUserId';
  static String kTheToken = 'the_token';
  static const String kCachedUserData = 'cached_user_data';
}
