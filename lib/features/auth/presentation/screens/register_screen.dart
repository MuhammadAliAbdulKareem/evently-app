import 'package:evently_app/core/routes/app_routes.dart';
import 'package:evently_app/core/theme/app_styles.dart';
import 'package:evently_app/core/utils/validators.dart';
import 'package:evently_app/core/widgets/app_primary_button.dart';
import 'package:evently_app/core/widgets/app_text_field.dart';
import 'package:evently_app/features/auth/presentation/cubit/auth_cubit.dart';
import 'package:evently_app/features/auth/presentation/cubit/auth_state.dart';
import 'package:evently_app/features/auth/presentation/widgets/auth_language_toggle.dart';
import 'package:evently_app/features/auth/presentation/widgets/auth_logo.dart';
import 'package:evently_app/l10n/app_localizations.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class RegisterScreen extends StatefulWidget {
  const RegisterScreen({super.key});

  @override
  State<RegisterScreen> createState() => _RegisterScreenState();
}

class _RegisterScreenState extends State<RegisterScreen> {
  final _formKey = GlobalKey<FormState>();
  final _nameController = TextEditingController();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();
  final _rePasswordController = TextEditingController();

  @override
  void dispose() {
    _nameController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    _rePasswordController.dispose();
    super.dispose();
  }

  void _onRegisterPressed() {
    if (!(_formKey.currentState?.validate() ?? false)) return;
    context.read<AuthCubit>().signUpWithEmail(
          name: _nameController.text,
          email: _emailController.text,
          password: _passwordController.text,
        );
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final l = AppLocalizations.of(context)!;

    return BlocListener<AuthCubit, AuthState>(
      listener: (context, state) {
        if (state is AuthAuthenticated) {
          Navigator.pushNamedAndRemoveUntil(
            context,
            AppRoutes.layout,
            (_) => false,
          );
        } else if (state is AuthError) {
          ScaffoldMessenger.of(context)
            ..hideCurrentSnackBar()
            ..showSnackBar(
              SnackBar(
                content: Text(state.message),
                backgroundColor: theme.colorScheme.error,
              ),
            );
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(
            l.register,
            style: AppStyles.inter20(context).copyWith(
              color: theme.colorScheme.primary,
              fontWeight: FontWeight.w500,
            ),
          ),
          iconTheme: IconThemeData(color: theme.colorScheme.primary),
        ),
        body: SafeArea(
          child: SingleChildScrollView(
            padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 16),
            child: Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  const AuthLogo(),
                  const SizedBox(height: 24),
                  AppTextField(
                    controller: _nameController,
                    hintText: l.name,
                    prefixIcon: Icons.person_rounded,
                    textInputAction: TextInputAction.next,
                    validator: (value) => AppValidators.validateRequired(
                      value,
                      message: l.nameRequired,
                    ),
                  ),
                  const SizedBox(height: 16),
                  AppTextField(
                    controller: _emailController,
                    hintText: l.email,
                    prefixIcon: Icons.email_rounded,
                    keyboardType: TextInputType.emailAddress,
                    textInputAction: TextInputAction.next,
                    validator: (value) => AppValidators.validateEmail(
                      value,
                      emptyMessage: l.emailRequired,
                      invalidMessage: l.invalidEmail,
                    ),
                  ),
                  const SizedBox(height: 16),
                  AppTextField(
                    controller: _passwordController,
                    hintText: l.password,
                    prefixIcon: Icons.lock_rounded,
                    isPassword: true,
                    textInputAction: TextInputAction.next,
                    validator: (value) => AppValidators.validatePassword(
                      value,
                      emptyMessage: l.passwordRequired,
                      minLengthMessage: l.passwordTooShort,
                    ),
                  ),
                  const SizedBox(height: 16),
                  AppTextField(
                    controller: _rePasswordController,
                    hintText: l.rePassword,
                    prefixIcon: Icons.lock_rounded,
                    isPassword: true,
                    textInputAction: TextInputAction.done,
                    validator: (value) => AppValidators.validateConfirmPassword(
                      value,
                      _passwordController.text,
                      emptyMessage: l.confirmPasswordRequired,
                      mismatchMessage: l.passwordsDoNotMatch,
                    ),
                  ),
                  const SizedBox(height: 20),
                  BlocBuilder<AuthCubit, AuthState>(
                    builder: (context, state) {
                      return AppPrimaryButton(
                        label: l.createAccount,
                        isLoading: state is AuthLoading,
                        onPressed: _onRegisterPressed,
                      );
                    },
                  ),
                  const SizedBox(height: 20),
                  Wrap(
                    alignment: WrapAlignment.center,
                    crossAxisAlignment: WrapCrossAlignment.center,
                    spacing: 6,
                    children: [
                      Text(
                        l.alreadyHaveAccount,
                        style: AppStyles.inter16(context).copyWith(
                          fontWeight: FontWeight.w500,
                        ),
                      ),
                      GestureDetector(
                        onTap: () => Navigator.pop(context),
                        child: Text(
                          l.login,
                          style: AppStyles.inter16(context).copyWith(
                            color: theme.colorScheme.primary,
                            fontWeight: FontWeight.bold,
                            fontStyle: FontStyle.italic,
                            decoration: TextDecoration.underline,
                            decorationColor: theme.colorScheme.primary,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 24),
                  const AuthLanguageToggle(),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}
