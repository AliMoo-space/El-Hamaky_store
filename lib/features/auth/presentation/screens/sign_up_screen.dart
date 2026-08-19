import 'dart:developer';

import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:el_hamaky_store/core/design_system/colors/app_colors.dart';
import 'package:el_hamaky_store/core/design_system/spacing/app_spacing.dart';
import 'package:el_hamaky_store/core/design_system/typography/app_text_styles.dart';
import 'package:el_hamaky_store/core/design_system/widgets/buttons/app_button.dart';
import 'package:el_hamaky_store/core/design_system/widgets/buttons/app_icon_button.dart';
import 'package:el_hamaky_store/core/design_system/widgets/feedback/app_snack_bar.dart';
import 'package:el_hamaky_store/core/design_system/widgets/inputs/app_text_field.dart';
import 'package:el_hamaky_store/core/design_system/widgets/media/app_assets.dart';
import 'package:el_hamaky_store/core/design_system/widgets/media/app_image.dart';
import 'package:el_hamaky_store/core/design_system/widgets/text/app_text.dart';
import 'package:el_hamaky_store/core/routing/app_routes.dart';
import 'package:el_hamaky_store/core/utils/app_validator.dart';
import 'package:el_hamaky_store/features/auth/presentation/cubit/auth_cubit.dart';

class SignUpScreen extends StatefulWidget {
  const SignUpScreen({super.key});

  @override
  State<SignUpScreen> createState() => _SignUpScreenState();
}

class _SignUpScreenState extends State<SignUpScreen> {
  final emailController = TextEditingController(text: 'ali5553754@gmail.com');
  final passwordController = TextEditingController();
  final confirmPasswordController = TextEditingController();
  final nameController = TextEditingController(text: 'علي محمد');
  final phoneController = TextEditingController(text: '01551713043');
  final _formKey = GlobalKey<FormState>();

  void _signUp() {
    if (_formKey.currentState!.validate()) {
      final email = emailController.text.trim();
      final password = passwordController.text.trim();
      final fullName = nameController.text.trim();
      final phone = phoneController.text.trim();

      context.read<AuthCubit>().signUp(
        email: email,
        password: password,
        fullName: fullName,
        phone: phone,
      );
    }
  }

  @override
  void dispose() {
    emailController.dispose();
    passwordController.dispose();
    confirmPasswordController.dispose();
    nameController.dispose();
    phoneController.dispose();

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
            log(state.message);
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
                        Align(
                          alignment: Alignment.centerRight,
                          child: AppIconButton(
                            icon: Icons.arrow_back_ios_sharp,
                            tooltip: 'رجوع',
                            variant: AppIconButtonVariant.ghost,
                            onPressed: () {
                              context.pop();
                            },
                          ),
                        ),
                        AppImage(assetPath: AppAssets.appIcon),
                        const AppText(
                          'إنشاء حساب جديد',
                          textAlign: TextAlign.center,
                          style: AppTextStyles.headlineSmall,
                        ),
                        const SizedBox(height: AppSpacing.space8),
                        AppText(
                          'أدخل بياناتك للمتابعة',
                          textAlign: TextAlign.center,
                          style: AppTextStyles.bodyMedium.copyWith(
                            color: AppColors.textSecondary,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.space32),
                        AppTextField(
                          label: 'الاسم الكامل',
                          hintText: 'أدخل اسمك الكامل',
                          type: AppTextFieldType.text,

                          controller: nameController,
                          validator: AppValidators.required(
                            message: 'الاسم الكامل مطلوب.',
                          ),
                        ),
                        const SizedBox(height: AppSpacing.space16),
                        AppTextField(
                          label: 'رقم الهاتف',
                          hintText: '05xxxxxxxx',
                          type: AppTextFieldType.phone,
                          controller: phoneController,
                          validator: AppValidators.phone(),
                        ),
                        const SizedBox(height: AppSpacing.space16),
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
                        const SizedBox(height: AppSpacing.space16),
                        AppTextField(
                          label: 'تأكيد كلمة المرور',
                          hintText: '••••••••',
                          type: AppTextFieldType.password,
                          controller: confirmPasswordController,
                          validator: AppValidators.confirmPassword(
                            passwordController,
                          ),
                        ),
                        const SizedBox(height: AppSpacing.space24),
                        AppButton(
                          onPressed: _signUp,
                          isLoading: state is AuthLoading,
                          text: 'إنشاء حساب',
                        ),
                        const SizedBox(height: AppSpacing.space16),
                        Text.rich(
                          textAlign: TextAlign.center,
                          TextSpan(
                            text: 'لديك حساب بالفعل؟ ',
                            style: AppTextStyles.bodyMedium.copyWith(
                              color: AppColors.textSecondary,
                            ),
                            children: [
                              TextSpan(
                                text: 'سجل الدخول',

                                recognizer: TapGestureRecognizer()
                                  ..onTap = () {
                                    context.pushNamed(AppRoutes.signInScreen);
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
