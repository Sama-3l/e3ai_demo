import 'package:e3ai/constants/methods.dart';
import 'package:e3ai/constants/strings.dart';
import 'package:e3ai/constants/theme_extensions.dart';
import 'package:e3ai/features/login/presentation/business_logic/cubits/cubit/auth_cubit.dart';
import 'package:e3ai/features/login/presentation/widgets/loginButton.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';

class LogInPage extends StatefulWidget {
  const LogInPage({super.key});

  @override
  State<LogInPage> createState() => _LogInPageState();
}

class _LogInPageState extends State<LogInPage> {
  bool _obscurePassword = true;
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      resizeToAvoidBottomInset: true, // important
      body: SafeArea(
        child: LayoutBuilder(
          builder: (context, constraints) {
            return SingleChildScrollView(
              padding: const EdgeInsets.symmetric(horizontal: 16.0),
              child: ConstrainedBox(
                constraints: BoxConstraints(minHeight: constraints.maxHeight),
                child: IntrinsicHeight(
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      const Spacer(),
                      SvgPicture.asset(
                        "assets/logo/e3ai_logo.svg",
                        height: 160,
                        width: 160,
                      ),
                      const Spacer(),
                      Padding(
                        padding: const EdgeInsets.only(bottom: 8.0),
                        child: Text(
                          StringConstants.welcome,
                          style: TextStyles.juraBold.defaultWhite.copyWith(
                            fontSize: 40,
                            letterSpacing: -4,
                          ),
                        ),
                      ),
                      Padding(
                        padding: const EdgeInsets.only(bottom: 40.0),
                        child: Text(
                          StringConstants.signInMessage,
                          style: TextStyles.juraMedium.copyWith(
                            fontSize: 12,
                            color: AppColors.defaultWhite.withValues(
                              alpha: 0.7,
                            ),
                          ),
                        ),
                      ),

                      TextField(
                        controller: _emailController,
                        keyboardType: TextInputType.emailAddress,
                        style: TextStyles.juraMedium.copyWith(
                          color: AppColors.defaultWhite,
                        ),
                        decoration: InputDecoration(
                          hintText: "Email",
                          hintStyle: TextStyles.juraMedium.copyWith(
                            letterSpacing: -0.5,
                            color: AppColors.defaultWhite.withValues(
                              alpha: 0.5,
                            ),
                          ),
                          filled: true,
                          fillColor: AppColors.defaultWhite.withValues(
                            alpha: 0.1,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide.none,
                          ),
                        ),
                      ),
                      const SizedBox(height: 8),

                      TextField(
                        controller: _passwordController,
                        obscureText: _obscurePassword,
                        style: TextStyles.juraMedium.copyWith(
                          color: AppColors.defaultWhite,
                        ),
                        decoration: InputDecoration(
                          hintText: "Password",
                          hintStyle: TextStyles.juraMedium.copyWith(
                            letterSpacing: -0.5,
                            color: AppColors.defaultWhite.withValues(
                              alpha: 0.5,
                            ),
                          ),
                          filled: true,
                          fillColor: AppColors.defaultWhite.withValues(
                            alpha: 0.1,
                          ),
                          border: OutlineInputBorder(
                            borderRadius: BorderRadius.circular(12),
                            borderSide: BorderSide.none,
                          ),
                          suffixIcon: IconButton(
                            icon: Icon(
                              _obscurePassword
                                  ? Icons.visibility_off
                                  : Icons.visibility,
                              color: AppColors.defaultWhite.withValues(
                                alpha: 0.7,
                              ),
                            ),
                            onPressed: () {
                              setState(() {
                                _obscurePassword = !_obscurePassword;
                              });
                            },
                          ),
                        ),
                      ),
                      const SizedBox(height: 16),

                      Loginbutton(
                        loginType: Login.email,
                        onTap: () {
                          final email = _emailController.text.trim();
                          final password = _passwordController.text.trim();
                          context.read<AuthCubit>().signInWithEmailPassword(
                            email,
                            password,
                          );
                        },
                      ),

                      Padding(
                        padding: const EdgeInsets.symmetric(vertical: 24.0),
                        child: Methods.buildOrDivider(context),
                      ),

                      Loginbutton(
                        loginType: Login.google,
                        onTap: () =>
                            context.read<AuthCubit>().signInWithGoogle(),
                      ),
                      Loginbutton(
                        loginType: Login.apple,
                        onTap: () =>
                            context.read<AuthCubit>().signInWithApple(),
                      ),
                      const Spacer(),
                    ],
                  ),
                ),
              ),
            );
          },
        ),
      ),
    );
  }
}
