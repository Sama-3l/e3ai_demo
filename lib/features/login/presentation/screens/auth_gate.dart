import 'package:e3ai/constants/enums.dart';
import 'package:e3ai/constants/theme_extensions.dart';
import 'package:e3ai/features/home/presentation/screens/homepage.dart';
import 'package:e3ai/features/login/presentation/business_logic/cubits/cubit/auth_cubit.dart';
import 'package:e3ai/features/login/presentation/screens/login.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AuthGate extends StatelessWidget {
  const AuthGate({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<AuthCubit, AuthState>(
      builder: (context, state) {
        if (state is AuthAuthenticated) {
          return const HomePage(appState: AppState.notCharging);
        } else if (state is AuthLoading) {
          return const Center(
            child: CircularProgressIndicator(color: AppColors.electricGreen),
          );
        } else {
          return LogInPage();
        }
      },
    );
  }
}
