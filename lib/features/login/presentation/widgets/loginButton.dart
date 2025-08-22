import 'package:e3ai/constants/strings.dart';
import 'package:e3ai/constants/theme_extensions.dart';
import 'package:e3ai/features/login/data/logo.dart';
import 'package:flutter/material.dart';
import 'package:iconify_flutter/iconify_flutter.dart';

class Loginbutton extends StatelessWidget {
  const Loginbutton({super.key, required this.onTap, this.google = false});

  final Function() onTap;
  final bool google;

  @override
  Widget build(BuildContext context) {
    return ElevatedButton(
      onPressed: () {
        onTap();
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: google
            ? AppColors.onSurfaceBlack
            : AppColors.defaultWhite,
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Padding(
            padding: EdgeInsetsGeometry.only(right: 8),
            child: Text(
              google
                  ? StringConstants.signInWithGoogle
                  : StringConstants.signInWithApple,
              style: google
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
          Iconify(
            google ? googleIcon : appleIcon,
            size: 16,
            color: google ? null : AppColors.background,
          ),
        ],
      ),
    );
  }
}
