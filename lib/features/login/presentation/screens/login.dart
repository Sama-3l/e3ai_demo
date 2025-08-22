import 'package:e3ai/constants/strings.dart';
import 'package:e3ai/constants/theme_extensions.dart';
import 'package:e3ai/features/login/presentation/business_logic/cubits/cubit/auth_cubit.dart';
import 'package:e3ai/features/login/presentation/widgets/loginButton.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';

class LogInPage extends StatelessWidget {
  LogInPage({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: SizedBox(
        width: double.infinity,
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Spacer(),
              SvgPicture.asset(
                "assets/logo/e3ai_logo.svg",
                height: 160,
                width: 160,
              ),
              Spacer(),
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
                    color: AppColors.defaultWhite.withValues(alpha: 0.7),
                  ),
                ),
              ),
              Loginbutton(
                onTap: () => context.read<AuthCubit>().signInWithGoogle(),
                google: true,
              ),
              Loginbutton(onTap: () {}),
              Spacer(),
            ],
          ),
        ),
      ),
    );
  }
}
