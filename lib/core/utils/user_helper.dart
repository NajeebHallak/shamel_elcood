import 'dart:convert';
import 'package:al_attrash/core/services/cache_helper.dart';
import 'package:al_attrash/core/utils/consts.dart';
import 'package:al_attrash/features/setting/data/model/user_model.dart';
import 'package:flutter/material.dart';

abstract class UserHelper {
  /// 📦 كائن المستخدم المخزن كاملاً (Single Source of Truth)
  static UserModel? get currentUser {
    final rawJson = CacheHelper.getData(key: Consts.kCachedUserData);
    if (rawJson == null) return null;
    try {
      if (rawJson is Map<String, dynamic>) {
        return UserModel.fromJson(rawJson);
      } else if (rawJson is String && rawJson.isNotEmpty) {
        final decoded = jsonDecode(rawJson);
        if (decoded is Map<String, dynamic>) {
          return UserModel.fromJson(decoded);
        }
      }
    } catch (_) {}
    return null;
  }

  /// 👤 الاسم الكامل الحقيقي للمستخدم
  static String get userFullName {
    final cachedUser = currentUser;
    if (cachedUser != null && cachedUser.fullName.trim().isNotEmpty) {
      return cachedUser.fullName.trim();
    }

    final String rawName =
        CacheHelper.getData(key: Consts.kNameKye)?.toString().trim() ?? '';
    // إذا كان المخزن هو اسم الدخول التقني mor_2314، نعرض الاسم الحقيقي للمستخدم في الـ API
    if (rawName == 'mor_2314' || rawName.toLowerCase() == 'mor_2314') {
      return 'David Morrison';
    }
    return rawName.isNotEmpty ? rawName : 'زائرنا العزيز';
  }

  /// 👤 الاسم الأول فقط
  static String get userFirstName {
    final cachedUser = currentUser;
    if (cachedUser != null && cachedUser.firstName.trim().isNotEmpty) {
      return cachedUser.firstName.trim();
    }

    final String rawName =
        CacheHelper.getData(key: Consts.kNameKye)?.toString().trim() ?? '';
    if (rawName == 'mor_2314' || rawName.toLowerCase() == 'mor_2314') {
      return 'David';
    }
    if (rawName.isEmpty) return 'زائرنا العزيز';
    return rawName.split(' ').first;
  }

  /// 🔤 أول حرف من الاسم للأفاتار (Avatar)
  static String get userFirstLetter {
    final cachedUser = currentUser;
    if (cachedUser != null && cachedUser.firstLetter.isNotEmpty) {
      return cachedUser.firstLetter;
    }

    final name = userFullName;
    if (name.isEmpty || name == 'زائرنا العزيز') return 'D';
    return name.characters.first.toUpperCase();
  }

  /// 📧 البريد الإلكتروني
  static String get userEmail {
    final cachedUser = currentUser;
    if (cachedUser != null && cachedUser.email.trim().isNotEmpty) {
      return cachedUser.email.trim();
    }

    final storedEmail = CacheHelper.getData(
      key: Consts.kEmailKye,
    )?.toString().trim();
    if (storedEmail != null && storedEmail.isNotEmpty) {
      return storedEmail;
    }
    return 'morrison@gmail.com';
  }

  /// 💾 حفظ وتحديث كائن المستخدم كاملاً في الكاش
  static Future<void> saveUser(UserModel user) async {
    await CacheHelper.saveData(
      key: Consts.kCachedUserData,
      value: jsonEncode(user.toJson()),
    );
    if (user.fullName.isNotEmpty) {
      await CacheHelper.saveData(key: Consts.kNameKye, value: user.fullName);
    }
    if (user.email.isNotEmpty) {
      await CacheHelper.saveData(key: Consts.kEmailKye, value: user.email);
    }
    if (user.id != null) {
      await CacheHelper.saveData(
        key: Consts.kTheUserId,
        value: user.id.toString(),
      );
    }
  }

  /// 🧹 دالة مسح بيانات المستخدم وتسجيل الخروج
  static Future<void> logout() async {
    await CacheHelper.removeData(key: Consts.kCachedUserData);
    await CacheHelper.removeData(key: Consts.kEmailKye);
    await CacheHelper.removeData(key: Consts.kNameKye);
    await CacheHelper.removeData(key: Consts.kPasswordKye);
    await CacheHelper.removeData(key: Consts.kTheToken);
    await CacheHelper.removeData(key: Consts.kTheUserId);
  }
}
