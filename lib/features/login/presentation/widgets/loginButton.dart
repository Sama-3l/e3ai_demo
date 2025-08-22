import 'package:e3ai/constants/strings.dart';
import 'package:e3ai/constants/theme_extensions.dart';
import 'package:e3ai/features/login/data/logo.dart';
import 'package:flutter/material.dart';
import 'package:iconify_flutter/iconify_flutter.dart';

enum Login { google, apple, email }

class Loginbutton extends StatelessWidget {
  const Loginbutton({super.key, required this.onTap, required this.loginType});

  final Function() onTap;
  final Login loginType;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () {
        onTap();
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: loginType == Login.google
            ? AppColors.onSurfaceBlack
            : loginType == Login.apple
            ? AppColors.defaultWhite
            : AppColors.electricGreen,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Padding(
            padding: EdgeInsetsGeometry.only(right: 8),
            child: Text(
              loginType == Login.google
                  ? StringConstants.signInWithGoogle
                  : loginType == Login.apple
                  ? StringConstants.signInWithApple
                  : StringConstants.signIn,
              style: loginType == Login.google
                  ? TextStyles.juraBold.defaultWhite.copyWith(
                      fontSize: 12,
                      letterSpacing: -0.5,
                    )
                  : TextStyles.juraBold.backgroundBlack.copyWith(
                      fontSize: 12,
                      letterSpacing: -0.5,
                    ),
            ),
          ),
          if (loginType == Login.google || loginType == Login.apple)
            Iconify(
              loginType == Login.google ? googleIcon : appleIcon,
              size: 16,
              color: loginType == Login.google ? null : AppColors.background,
            ),
        ],
      ),
    );
  }
}
