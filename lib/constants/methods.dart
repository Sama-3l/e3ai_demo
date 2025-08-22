import 'package:e3ai/constants/theme_extensions.dart';
import 'package:flutter/material.dart';

class Methods {
  static String formatNumber(double value) {
    // Round to 1 decimal place first
    double rounded = double.parse(value.toStringAsFixed(1));

    // If it's a whole number, return int
    if (rounded == rounded.toInt()) {
      return rounded.toInt().toString();
    } else {
      return rounded.toString();
    }
  }

  static Widget buildOrDivider(BuildContext context) {
    return Row(
      children: [
        const Expanded(
          child: Divider(
            thickness: 1,
            endIndent: 10,
            color: Colors.white24, // tweak with your theme
          ),
        ),
        Text(
          "OR",
          style: TextStyles.juraMedium.copyWith(
            color: AppColors.defaultWhite.withValues(alpha: 0.7),
            fontSize: 12,
          ),
        ),
        const Expanded(
          child: Divider(thickness: 1, indent: 10, color: Colors.white24),
        ),
      ],
    );
  }
}
