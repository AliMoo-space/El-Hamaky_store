import 'dart:developer';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:el_hamaky_store/core/design_system/spacing/app_spacing.dart';
import 'package:el_hamaky_store/core/design_system/widgets/buttons/app_button.dart';
import 'package:el_hamaky_store/core/design_system/colors/app_colors.dart';
import 'package:el_hamaky_store/core/design_system/typography/app_text_styles.dart';
import 'package:el_hamaky_store/core/design_system/widgets/feedback/app_snack_bar.dart';
import 'package:el_hamaky_store/core/design_system/widgets/media/app_assets.dart';
import 'package:el_hamaky_store/core/design_system/widgets/media/app_image.dart';
import 'package:el_hamaky_store/core/design_system/widgets/text/app_text.dart';
import 'package:el_hamaky_store/core/design_system/widgets/inputs/app_text_field.dart';
import 'package:el_hamaky_store/core/routing/app_routes.dart';
import 'package:el_hamaky_store/core/utils/app_validator.dart';
import 'package:el_hamaky_store/features/auth/presentation/cubit/auth_cubit.dart';

class SignInScreen extends StatefulWidget {
  const SignInScreen({super.key});

  @override
  State<SignInScreen> createState() => _SignInScreenState();
}

class _SignInScreenState extends State<SignInScreen> {
  final emailController = TextEditingController(text: 'ali5553754@gmail.com');
  final passwordController = TextEditingController(text: '123#Ali');
  final _formKey = GlobalKey<FormState>();

  void _signIn() {
    if (_formKey.currentState!.validate()) {
      final email = emailController.text.trim();
      final password = passwordController.text.trim();
      context.read<AuthCubit>().signIn(email: email, password: password);
    }
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocConsumer<AuthCubit, AuthState>(
        listener: (context, state) {
          if (state is Authenticated) {
            context.pushNamed(AppRoutes.homeScreen);
            AppSnackBar.success(context, message: 'تم تسجيل الدخول بنجاح');
          }
          if (state is AuthFailure) {
            AppSnackBar.error(context, message: state.message);
            log('AuthFailure: ${state.message}');
          }
        },
        builder: (context, state) {
          return Form(
            key: _formKey,
            child: SafeArea(
              child: Center(
                child: SingleChildScrollView(
                  padding: const EdgeInsets.all(AppSpacing.space24),
                  child: ConstrainedBox(
                    constraints: const BoxConstraints(maxWidth: 420),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        AppImage(assetPath: AppAssets.appIcon),
                        const AppText(
                          'مرحبًا بعودتك',
                          textAlign: TextAlign.center,
                          style: AppTextStyles.headlineSmall,
                        ),
                        const SizedBox(height: AppSpacing.space8),
                        AppText(
                          'سجل الدخول للمتابعة',
                          textAlign: TextAlign.center,
                          style: AppTextStyles.bodyMedium.copyWith(
                            color: AppColors.textSecondary,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.space32),
                        AppTextField(
                          label: 'البريد الإلكتروني',
                          hintText: 'example@email.com',
                          type: AppTextFieldType.email,
                          controller: emailController,
                          validator: AppValidators.email(),
                        ),
                        const SizedBox(height: AppSpacing.space16),
                        AppTextField(
                          label: 'كلمة المرور',
                          hintText: '••••••••',
                          type: AppTextFieldType.password,
                          controller: passwordController,
                          validator: AppValidators.password(),
                        ),
                        const SizedBox(height: AppSpacing.space24),
                        AppButton(
                          onPressed: _signIn,
                          text: 'تسجيل الدخول',

                          isLoading: state is AuthLoading,
                        ),
                        const SizedBox(height: AppSpacing.space16),
                        Text.rich(
                          textAlign: TextAlign.center,
                          TextSpan(
                            text: 'ليس لديك حساب؟ ',
                            style: AppTextStyles.bodyMedium.copyWith(
                              color: AppColors.textSecondary,
                            ),
                            children: [
                              TextSpan(
                                text: 'سجل الآن',

                                recognizer: TapGestureRecognizer()
                                  ..onTap = () {
                                    context.pushNamed(AppRoutes.signUpScreen);
                                  },
                                style: AppTextStyles.bodyMedium.copyWith(
                                  color: AppColors.primary,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
