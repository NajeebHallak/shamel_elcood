import 'package:al_attrash/core/localization/l10n/app_localizations.dart';
import 'package:cherry_toast/cherry_toast.dart';
import 'package:cherry_toast/resources/arrays.dart';
import 'package:flutter/material.dart';

class ToastHelper {
  // 🟢 تنبيه النجاح
  static void showSuccess(
    BuildContext context, {
    required String message,
    required AppLocalizations l10n,
    String? title,
  }) {
    CherryToast.success(
      backgroundColor: Theme.of(context).colorScheme.primary,
      shadowColor: Colors.black.withValues(alpha: 0.15),
      title: Text(
        title ?? l10n.success,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
      description: Text(
        message,
        style: TextStyle(
          color: Colors.white.withValues(alpha: 0.95),
          fontSize: 13,
        ),
      ),
      animationType: AnimationType.fromTop,
      toastDuration: const Duration(seconds: 3),
    ).show(context);
  }

  // 🔴 تنبيه الخطأ
  static void showError(
    BuildContext context, {
    required String message,
    required AppLocalizations l10n,
    String? title,
  }) {
    CherryToast.error(
      backgroundColor: Theme.of(context).colorScheme.error,
      shadowColor: Colors.black.withValues(alpha: 0.15),
      title: Text(
        title ?? l10n.error,
        style: const TextStyle(
          color: Colors.white,
          fontWeight: FontWeight.bold,
        ),
      ),
      description: Text(
        message,
        style: TextStyle(
          color: Colors.white.withValues(alpha: 0.95),
          fontSize: 13,
        ),
      ),
      animationType: AnimationType.fromTop,
      toastDuration: const Duration(seconds: 3),
    ).show(context);
  }
}
