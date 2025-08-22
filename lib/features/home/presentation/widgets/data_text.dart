import 'package:e3ai/constants/theme_extensions.dart';
import 'package:flutter/material.dart';

class DataText extends StatelessWidget {
  const DataText({
    super.key,
    required this.data,
    required this.unit,
    required this.color,
    this.dataFontSize = 32,
    this.unitFontSize = 12,
    this.letterSpacing = 0.1,
  });

  final String data;
  final String unit;
  final Color color;
  final double dataFontSize;
  final double unitFontSize;
  final double letterSpacing;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.baseline,
      textBaseline: TextBaseline.alphabetic,
      children: [
        Text(
          data,
          style: TextStyles.juraBold.defaultWhite.copyWith(
            fontSize: dataFontSize,
            letterSpacing: -(dataFontSize * letterSpacing),
            height: 1,
            color: color,
          ),
        ),
        const SizedBox(width: 4), // spacing between number and unit
        Text(
          unit.toUpperCase(),
          style: TextStyles.juraBold.copyWith(
            fontSize: unitFontSize,
            letterSpacing: -(unitFontSize * letterSpacing),
            height: 1,
            color: color,
          ),
        ),
      ],
    );
  }
}
