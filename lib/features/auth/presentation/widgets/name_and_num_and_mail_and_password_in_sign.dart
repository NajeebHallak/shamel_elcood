import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:al_attrash/core/localization/l10n/app_localizations.dart';
import 'package:al_attrash/core/wigets/app_animate.dart';
import 'package:al_attrash/features/auth/data/model/sign_up_model.dart';
import 'package:al_attrash/features/auth/presentation/cubit/sign_up/sign_up_cubit.dart';
import 'package:al_attrash/features/auth/presentation/widgets/custom_text_form_fild.dart';
import 'package:al_attrash/features/auth/presentation/widgets/magical_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class NameAndNumAndMailAndPasswordInSign extends StatefulWidget {
  const NameAndNumAndMailAndPasswordInSign({super.key});

  @override
  State<NameAndNumAndMailAndPasswordInSign> createState() =>
      _NameAndNumAndMailAndPasswordInSignState();
}

class _NameAndNumAndMailAndPasswordInSignState
    extends State<NameAndNumAndMailAndPasswordInSign> {
  final TextEditingController textUserNameController = TextEditingController();
  final TextEditingController textEmailController = TextEditingController();
  final TextEditingController textPasswordController = TextEditingController();
  final TextEditingController textConfirmPasswordController =
      TextEditingController();

  bool _isObscure = true;
  bool _isConfirmObscure = true;

  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  AutovalidateMode _autovalidateMode = AutovalidateMode.disabled;

  @override
  void dispose() {
    textUserNameController.dispose();
    textEmailController.dispose();
    textPasswordController.dispose();
    textConfirmPasswordController.dispose();
    super.dispose();
  }

  void _submitForm() {
    if (_formKey.currentState!.validate()) {
      final String username = textUserNameController.text.trim();
      final String email = textEmailController.text.trim();
      final String password = textPasswordController.text.trim();
      final String confirmPassword = textConfirmPasswordController.text.trim();

      final SignUpModel signUpModel = SignUpModel(
        userName: username,
        email: email,
        password: password,
        confirmPassword: confirmPassword,
        fullName: username,
      );

      BlocProvider.of<SignUpCubit>(context).getSignUp(signUpModel);
    } else {
      setState(() {
        _autovalidateMode = AutovalidateMode.always;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context)!;

    return Form(
      key: _formKey,
      autovalidateMode: _autovalidateMode,
      child: Column(
        children: [
          // 👤 1. حقل اسم المستخدم (Username)
          AppAnimate(
            type: AppAnimateType.bottomToTop,
            delayInMs: 2500,
            durationInMs: 650,
            child: CustomTextFormField(
              controller: textUserNameController,
              labelText: l10n.userName,
              hintText: l10n.signUpUserNameHint,
              prefixIcon: Icons.person,
              keyboardType: TextInputType.text,
              textInputAction: TextInputAction.next,
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return l10n.pleaseEnterName;
                }
                return null;
              },
            ),
          ),
          AppGap.h20,

          // 📧 2. حقل البريد الإلكتروني (Email)
          AppAnimate(
            type: AppAnimateType.bottomToTop,
            delayInMs: 2750,
            durationInMs: 650,
            child: CustomTextFormField(
              controller: textEmailController,
              labelText: l10n.yourEmail,
              prefixIcon: Icons.email,
              keyboardType: TextInputType.emailAddress,
              textInputAction: TextInputAction.next,
              validator: (value) {
                if (value == null || value.trim().isEmpty) {
                  return l10n.pleaseEnterEmail;
                }
                if (!value.trim().contains('@')) {
                  return l10n.pleaseEnterEmail;
                }
                return null;
              },
            ),
          ),
          AppGap.h20,

          // 🔑 3. حقل كلمة المرور (Password)
          AppAnimate(
            type: AppAnimateType.bottomToTop,
            delayInMs: 3000,
            durationInMs: 650,
            child: CustomTextFormField(
              controller: textPasswordController,
              labelText: l10n.yourPassword,
              prefixIcon: Icons.lock,
              suffixIcon: _isObscure ? Icons.visibility_off : Icons.visibility,
              onSuffixIconPressed: () {
                setState(() {
                  _isObscure = !_isObscure;
                });
              },
              keyboardType: TextInputType.visiblePassword,
              obscureText: _isObscure,
              textInputAction: TextInputAction.next,
              validator: (value) {
                final trimmedValue = value?.trim() ?? '';
                if (trimmedValue.isEmpty) {
                  return l10n.pleaseEnterPassword;
                }
                if (trimmedValue.length < 6) {
                  return l10n.passwordMustBeAtLeast8Characters;
                }
                return null;
              },
            ),
          ),
          AppGap.h20,

          // 🔑 4. حقل تأكيد كلمة المرور (Confirm Password)
          AppAnimate(
            type: AppAnimateType.bottomToTop,
            delayInMs: 3250,
            durationInMs: 650,
            child: CustomTextFormField(
              controller: textConfirmPasswordController,
              labelText: l10n.confirmPassword,
              prefixIcon: Icons.lock_outline,
              suffixIcon: _isConfirmObscure
                  ? Icons.visibility_off
                  : Icons.visibility,
              onSuffixIconPressed: () {
                setState(() {
                  _isConfirmObscure = !_isConfirmObscure;
                });
              },
              keyboardType: TextInputType.visiblePassword,
              obscureText: _isConfirmObscure,
              textInputAction: TextInputAction.done,
              onFieldSubmitted: (_) => _submitForm(),
              validator: (value) {
                final trimmedValue = value?.trim() ?? '';
                if (trimmedValue.isEmpty) {
                  return l10n.pleaseEnterPassword;
                }
                if (trimmedValue != textPasswordController.text.trim()) {
                  return l10n.passwordsDoNotMatch;
                }
                return null;
              },
            ),
          ),
          AppGap.h32,

          // 🚀 زر إنشاء الحساب التفاعلي
          AppAnimate(
            type: AppAnimateType.bottomToTop,
            delayInMs: 3500,
            durationInMs: 650,
            enableHover: true,
            hoverScale: 1.02,
            child: MagicalButton(text: l10n.signUp, onPressed: _submitForm),
          ),
        ],
      ),
    );
  }
}
