import 'package:al_attrash/core/constants/app_responsive_constants.dart';
import 'package:al_attrash/core/localization/l10n/app_localizations.dart';
import 'package:al_attrash/core/wigets/app_animate.dart';
import 'package:al_attrash/features/auth/presentation/cubit/login/login_cubit.dart';
import 'package:al_attrash/features/auth/presentation/widgets/custom_forget_password.dart';
import 'package:al_attrash/features/auth/presentation/widgets/custom_text_form_fild.dart';
import 'package:al_attrash/features/auth/presentation/widgets/magical_button.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class EmailAndPasswordInLogIn extends StatefulWidget {
  const EmailAndPasswordInLogIn({super.key});

  @override
  State<EmailAndPasswordInLogIn> createState() =>
      _EmailAndPasswordInLogInState();
}

class _EmailAndPasswordInLogInState extends State<EmailAndPasswordInLogIn> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  AutovalidateMode _autovalidateMode = AutovalidateMode.disabled;

  final TextEditingController textUserNameController = TextEditingController();
  final TextEditingController textPasswordController = TextEditingController();
  bool _isObscure = true;

  @override
  void dispose() {
    textUserNameController.dispose();
    textPasswordController.dispose();
    super.dispose();
  }

  Future<void> _submitForm() async {
    if (_formKey.currentState!.validate()) {
      final String username = textUserNameController.text.trim();
      final String password = textPasswordController.text.trim();

      BlocProvider.of<LoginCubit>(
        context,
      ).getLogin(userName: username, password: password);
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
          // 👤 1. حقل اسم المستخدم (Username) بحركة هادئة وأنيقة
          AppAnimate(
            type: AppAnimateType.bottomToTop,
            delayInMs: 2500,
            durationInMs: 700,
            child: CustomTextFormField(
              controller: textUserNameController,
              labelText: l10n.userName,
              hintText: l10n.userNameHint,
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

          // 🔑 2. حقل كلمة المرور (Password)
          AppAnimate(
            type: AppAnimateType.bottomToTop,
            delayInMs: 2750,
            durationInMs: 700,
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
              textInputAction: TextInputAction.done,
              onFieldSubmitted: (_) => _submitForm(),
              validator: (value) {
                final trimmedValue = value?.trim() ?? '';
                if (trimmedValue.isEmpty) {
                  return l10n.pleaseEnterPassword;
                }
                return null;
              },
            ),
          ),
          AppGap.h10,

          // ⚡ زر الحساب التجريبي السريع + نسيت كلمة المرور
          AppAnimate(
            type: AppAnimateType.bottomToTop,
            delayInMs: 3000,
            durationInMs: 700,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                GestureDetector(
                  onTap: () {
                    setState(() {
                      textUserNameController.text = 'mor_2314';
                      textPasswordController.text = '83r5^_';
                    });
                  },
                  child: Container(
                    padding: EdgeInsets.symmetric(
                      horizontal: 10.rW,
                      vertical: 5.rH,
                    ),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.12),
                      borderRadius: BorderRadius.circular(16.rW),
                      border: Border.all(
                        color: Colors.white.withValues(alpha: 0.25),
                        width: 1,
                      ),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Icon(
                          Icons.flash_on_rounded,
                          color: Colors.amberAccent,
                          size: 15.rW,
                        ),
                        SizedBox(width: 4.rW),
                        Text(
                          l10n.demoAccount,
                          style: TextStyle(
                            color: Colors.white.withValues(alpha: 0.9),
                            fontSize: 11.rW,
                            fontWeight: FontWeight.w600,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
                const CustomForgetPassword(),
              ],
            ),
          ),
          AppGap.h32,

          // 🚀 زر تسجيل الدخول التفاعلي
          AppAnimate(
            type: AppAnimateType.bottomToTop,
            delayInMs: 3250,
            durationInMs: 700,
            enableHover: true,
            hoverScale: 1.02,
            child: MagicalButton(
              text: l10n.logIn,
              onPressed: _submitForm,
            ),
          ),
        ],
      ),
    );
  }
}
