import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_ar.dart';
import 'app_localizations_en.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('ar'),
    Locale('en'),
  ];

  /// No description provided for @alAtrashStore.
  ///
  /// In ar, this message translates to:
  /// **'الأطرش استاذ القهوة'**
  String get alAtrashStore;

  /// No description provided for @yourEmail.
  ///
  /// In ar, this message translates to:
  /// **'البريد الإلكتروني'**
  String get yourEmail;

  /// No description provided for @yourPassword.
  ///
  /// In ar, this message translates to:
  /// **'كلمة المرور'**
  String get yourPassword;

  /// No description provided for @logIn.
  ///
  /// In ar, this message translates to:
  /// **'تسجيل الدخول'**
  String get logIn;

  /// No description provided for @forgotPassword.
  ///
  /// In ar, this message translates to:
  /// **'هل نسيت كلمة المرور؟'**
  String get forgotPassword;

  /// No description provided for @dontHaveAccount.
  ///
  /// In ar, this message translates to:
  /// **'ليس لديك حساب؟'**
  String get dontHaveAccount;

  /// No description provided for @signUp.
  ///
  /// In ar, this message translates to:
  /// **'إنشاء حساب'**
  String get signUp;

  /// No description provided for @yourName.
  ///
  /// In ar, this message translates to:
  /// **'الاسم'**
  String get yourName;

  /// No description provided for @phoneNumber.
  ///
  /// In ar, this message translates to:
  /// **'رقم الهاتف'**
  String get phoneNumber;

  /// No description provided for @alreadyHaveAccount.
  ///
  /// In ar, this message translates to:
  /// **'لديك حساب بالفعل؟'**
  String get alreadyHaveAccount;

  /// No description provided for @home.
  ///
  /// In ar, this message translates to:
  /// **'الرئيسية'**
  String get home;

  /// No description provided for @favorites.
  ///
  /// In ar, this message translates to:
  /// **'المفضلة'**
  String get favorites;

  /// No description provided for @orders.
  ///
  /// In ar, this message translates to:
  /// **'الطلبات'**
  String get orders;

  /// No description provided for @stores.
  ///
  /// In ar, this message translates to:
  /// **'المتجر'**
  String get stores;

  /// No description provided for @settings.
  ///
  /// In ar, this message translates to:
  /// **'الإعدادات'**
  String get settings;

  /// No description provided for @resetPassword.
  ///
  /// In ar, this message translates to:
  /// **'إعادة تعيين كلمة المرور'**
  String get resetPassword;

  /// No description provided for @enterPhoneNumber.
  ///
  /// In ar, this message translates to:
  /// **'أدخل رقم الهاتف'**
  String get enterPhoneNumber;

  /// No description provided for @sendCode.
  ///
  /// In ar, this message translates to:
  /// **'إرسال الرمز'**
  String get sendCode;

  /// No description provided for @verifyCode.
  ///
  /// In ar, this message translates to:
  /// **'التحقق من الرمز'**
  String get verifyCode;

  /// No description provided for @checkPhoneAndEnterCode.
  ///
  /// In ar, this message translates to:
  /// **'تفقد هاتفك وادخل الرمز الذي تم إرساله'**
  String get checkPhoneAndEnterCode;

  /// No description provided for @sendAgain.
  ///
  /// In ar, this message translates to:
  /// **'إعادة الإرسال'**
  String get sendAgain;

  /// No description provided for @codeIsMissing.
  ///
  /// In ar, this message translates to:
  /// **'الرمز مفقود'**
  String get codeIsMissing;

  /// No description provided for @pleaseEnterEmail.
  ///
  /// In ar, this message translates to:
  /// **'يرجى إدخال البريد الإلكتروني'**
  String get pleaseEnterEmail;

  /// No description provided for @pleaseEnterPassword.
  ///
  /// In ar, this message translates to:
  /// **'يرجى إدخال كلمة المرور'**
  String get pleaseEnterPassword;

  /// No description provided for @emailMustEndWithGmail.
  ///
  /// In ar, this message translates to:
  /// **'يجب أن ينتهي البريد الإلكتروني بـ @gmail.com'**
  String get emailMustEndWithGmail;

  /// No description provided for @pleaseEnterName.
  ///
  /// In ar, this message translates to:
  /// **'يرجى إدخال الاسم'**
  String get pleaseEnterName;

  /// No description provided for @pleaseEnterNumber.
  ///
  /// In ar, this message translates to:
  /// **'يرجى إدخال الرقم'**
  String get pleaseEnterNumber;

  /// No description provided for @invalidMobileNumber.
  ///
  /// In ar, this message translates to:
  /// **'رقم الهاتف غير صحيح'**
  String get invalidMobileNumber;

  /// No description provided for @passwordMustBeAtLeast8Characters.
  ///
  /// In ar, this message translates to:
  /// **'يجب أن تكون كلمة المرور 8 أحرف على الأقل'**
  String get passwordMustBeAtLeast8Characters;

  /// No description provided for @verifyYourAccount.
  ///
  /// In ar, this message translates to:
  /// **'تأكيد حسابك'**
  String get verifyYourAccount;

  /// No description provided for @myAccount.
  ///
  /// In ar, this message translates to:
  /// **'حسابي'**
  String get myAccount;

  /// No description provided for @changePassword.
  ///
  /// In ar, this message translates to:
  /// **'تغيير كلمة المرور'**
  String get changePassword;

  /// No description provided for @theme.
  ///
  /// In ar, this message translates to:
  /// **'الثيم'**
  String get theme;

  /// No description provided for @language.
  ///
  /// In ar, this message translates to:
  /// **'اللغة'**
  String get language;

  /// No description provided for @accountInformation.
  ///
  /// In ar, this message translates to:
  /// **'معلومات الحساب'**
  String get accountInformation;

  /// No description provided for @theNameIs.
  ///
  /// In ar, this message translates to:
  /// **'الاسم هو'**
  String get theNameIs;

  /// No description provided for @theNumberIs.
  ///
  /// In ar, this message translates to:
  /// **'الرقم هو'**
  String get theNumberIs;

  /// No description provided for @theEmailIs.
  ///
  /// In ar, this message translates to:
  /// **'البريد الإلكتروني هو'**
  String get theEmailIs;

  /// No description provided for @updateTheAccount.
  ///
  /// In ar, this message translates to:
  /// **'تحديث الحساب'**
  String get updateTheAccount;

  /// No description provided for @deleteAccount.
  ///
  /// In ar, this message translates to:
  /// **'حذف الحساب'**
  String get deleteAccount;

  /// No description provided for @enterCurrentPasswordThenNewPassword.
  ///
  /// In ar, this message translates to:
  /// **'أدخل كلمة المرور الحالية، ثم أدخل كلمة المرور الجديدة'**
  String get enterCurrentPasswordThenNewPassword;

  /// No description provided for @confirmPassword.
  ///
  /// In ar, this message translates to:
  /// **'تأكيد كلمة المرور'**
  String get confirmPassword;

  /// No description provided for @currentPassword.
  ///
  /// In ar, this message translates to:
  /// **'كلمة المرور الحالية'**
  String get currentPassword;

  /// No description provided for @newPassword.
  ///
  /// In ar, this message translates to:
  /// **'كلمة المرور الجديدة'**
  String get newPassword;

  /// No description provided for @lightMode.
  ///
  /// In ar, this message translates to:
  /// **'الوضع الفاتح'**
  String get lightMode;

  /// No description provided for @darkMode.
  ///
  /// In ar, this message translates to:
  /// **'الوضع الداكن'**
  String get darkMode;

  /// No description provided for @selectTheme.
  ///
  /// In ar, this message translates to:
  /// **'اختر المظهر'**
  String get selectTheme;

  /// No description provided for @selectLanguage.
  ///
  /// In ar, this message translates to:
  /// **'اختر اللغة'**
  String get selectLanguage;

  /// No description provided for @arabic.
  ///
  /// In ar, this message translates to:
  /// **'العربية'**
  String get arabic;

  /// No description provided for @english.
  ///
  /// In ar, this message translates to:
  /// **'الإنكليزية'**
  String get english;

  /// No description provided for @choose.
  ///
  /// In ar, this message translates to:
  /// **'اختيار'**
  String get choose;

  /// No description provided for @searchForTheCountry.
  ///
  /// In ar, this message translates to:
  /// **'ابحث عن الدولة'**
  String get searchForTheCountry;

  /// No description provided for @cancel.
  ///
  /// In ar, this message translates to:
  /// **'الغاء'**
  String get cancel;

  /// No description provided for @save.
  ///
  /// In ar, this message translates to:
  /// **'حفظ'**
  String get save;

  /// No description provided for @areYouSureYouWantToDeleteAccount.
  ///
  /// In ar, this message translates to:
  /// **'هل أنت تأكد من أنك تريد حذف الحساب؟ لا يمكنك التراجع عن هذا الإجراء.'**
  String get areYouSureYouWantToDeleteAccount;

  /// No description provided for @confirm.
  ///
  /// In ar, this message translates to:
  /// **'تأكيد'**
  String get confirm;

  /// No description provided for @changesSavedSuccessfully.
  ///
  /// In ar, this message translates to:
  /// **'تم حفظ التغيير بنجاح'**
  String get changesSavedSuccessfully;

  /// No description provided for @success.
  ///
  /// In ar, this message translates to:
  /// **'تم بنجاح'**
  String get success;

  /// No description provided for @error.
  ///
  /// In ar, this message translates to:
  /// **'خطأ'**
  String get error;

  /// No description provided for @passwordChangedSuccessfully.
  ///
  /// In ar, this message translates to:
  /// **'تم تغيير كلمة المرور بنجاح'**
  String get passwordChangedSuccessfully;

  /// No description provided for @showPassword.
  ///
  /// In ar, this message translates to:
  /// **'اظهر كلمة المرور'**
  String get showPassword;

  /// No description provided for @hidePassword.
  ///
  /// In ar, this message translates to:
  /// **'اخفاء كلمة المرور'**
  String get hidePassword;

  /// No description provided for @incorrectPassword.
  ///
  /// In ar, this message translates to:
  /// **'كلمة المرور خاطئة'**
  String get incorrectPassword;

  /// No description provided for @passwordsDoNotMatch.
  ///
  /// In ar, this message translates to:
  /// **'كلمة المرور غير متطابقة'**
  String get passwordsDoNotMatch;

  /// No description provided for @welcomeBack.
  ///
  /// In ar, this message translates to:
  /// **'مرحباً بك مجدداً!'**
  String get welcomeBack;

  /// No description provided for @welcomeToShamelStore.
  ///
  /// In ar, this message translates to:
  /// **'أهلاً بك في متجر شامل elcood'**
  String get welcomeToShamelStore;

  /// No description provided for @userName.
  ///
  /// In ar, this message translates to:
  /// **'اسم المستخدم'**
  String get userName;

  /// No description provided for @userNameHint.
  ///
  /// In ar, this message translates to:
  /// **'مثال: mor_2314'**
  String get userNameHint;

  /// No description provided for @welcomeToOurWorld.
  ///
  /// In ar, this message translates to:
  /// **'مرحباً بك في عالمنا!'**
  String get welcomeToOurWorld;

  /// No description provided for @createAccountWelcome.
  ///
  /// In ar, this message translates to:
  /// **'أنشئ حسابك وأهلاً بك في متجر شامل elcood'**
  String get createAccountWelcome;

  /// No description provided for @signUpUserNameHint.
  ///
  /// In ar, this message translates to:
  /// **'مثال: ahmad_dev'**
  String get signUpUserNameHint;

  /// No description provided for @enterUserNameToResetPassword.
  ///
  /// In ar, this message translates to:
  /// **'أدخل اسم المستخدم لاستعادة حسابك في متجر شامل elcood'**
  String get enterUserNameToResetPassword;

  /// No description provided for @passwordResetRequestSent.
  ///
  /// In ar, this message translates to:
  /// **'تم إرسال طلب استعادة الحساب بنجاح'**
  String get passwordResetRequestSent;

  /// No description provided for @rememberedPassword.
  ///
  /// In ar, this message translates to:
  /// **'تذكرت كلمة المرور؟'**
  String get rememberedPassword;

  /// No description provided for @demoAccount.
  ///
  /// In ar, this message translates to:
  /// **'حساب تجريبي ⚡'**
  String get demoAccount;

  /// No description provided for @categories.
  ///
  /// In ar, this message translates to:
  /// **'التصنيفات'**
  String get categories;

  /// No description provided for @searchOurProducts.
  ///
  /// In ar, this message translates to:
  /// **'ابحث عن منتجاتنا...'**
  String get searchOurProducts;

  /// No description provided for @welcomeUser.
  ///
  /// In ar, this message translates to:
  /// **'أهلاً بك'**
  String get welcomeUser;

  /// No description provided for @dearGuest.
  ///
  /// In ar, this message translates to:
  /// **'زائرنا العزيز'**
  String get dearGuest;

  /// No description provided for @allCategories.
  ///
  /// In ar, this message translates to:
  /// **'جميع التصنيفات'**
  String get allCategories;

  /// No description provided for @logout.
  ///
  /// In ar, this message translates to:
  /// **'تسجيل الخروج'**
  String get logout;

  /// No description provided for @areYouSureYouWantToLogout.
  ///
  /// In ar, this message translates to:
  /// **'هل أنت متأكد من تسجيل الخروج؟'**
  String get areYouSureYouWantToLogout;

  /// No description provided for @logoutWarning.
  ///
  /// In ar, this message translates to:
  /// **'تنبيه: سيؤدي تسجيل الخروج إلى إنهاء جلستك الحالية، وسيتوجب عليك تسجيل الدخول مرة أخرى للوصول إلى حسابك.'**
  String get logoutWarning;

  /// No description provided for @personalInfo.
  ///
  /// In ar, this message translates to:
  /// **'المعلومات الشخصية'**
  String get personalInfo;

  /// No description provided for @addressInfo.
  ///
  /// In ar, this message translates to:
  /// **'عنوان التوصيل والإقامة'**
  String get addressInfo;

  /// No description provided for @city.
  ///
  /// In ar, this message translates to:
  /// **'المدينة'**
  String get city;

  /// No description provided for @streetAndNumber.
  ///
  /// In ar, this message translates to:
  /// **'الشارع ورقم المبنى'**
  String get streetAndNumber;

  /// No description provided for @zipCode.
  ///
  /// In ar, this message translates to:
  /// **'الرمز البريدي'**
  String get zipCode;

  /// No description provided for @fullName.
  ///
  /// In ar, this message translates to:
  /// **'الاسم الكامل'**
  String get fullName;

  /// No description provided for @allProducts.
  ///
  /// In ar, this message translates to:
  /// **'كل المنتجات'**
  String get allProducts;

  /// No description provided for @searchPromptTitle.
  ///
  /// In ar, this message translates to:
  /// **'ابحث في المتجر'**
  String get searchPromptTitle;

  /// No description provided for @searchPromptSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'اكتب اسم المنتج أو التصنيف للبدء بالبحث'**
  String get searchPromptSubtitle;

  /// No description provided for @noSearchResults.
  ///
  /// In ar, this message translates to:
  /// **'لم يتم العثور على أي نتائج'**
  String get noSearchResults;

  /// No description provided for @noSearchResultsSubtitle.
  ///
  /// In ar, this message translates to:
  /// **'جرّب البحث بكلمات أخرى'**
  String get noSearchResultsSubtitle;

  /// No description provided for @cart.
  ///
  /// In ar, this message translates to:
  /// **'السلة'**
  String get cart;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['ar', 'en'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'ar':
      return AppLocalizationsAr();
    case 'en':
      return AppLocalizationsEn();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}
