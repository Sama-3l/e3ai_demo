import 'package:e3ai/constants/theme_extensions.dart';
import 'package:flutter/material.dart';

class SectionHeading extends StatelessWidget {
  const SectionHeading({super.key, required this.title});

  final String title;

  @override
  Widget build(BuildContext context) {
    return Text(
      title.toUpperCase(),
      softWrap: true,
      maxLines: 2,
      style: TextStyles.juraBold.defaultWhite.copyWith(
        fontSize: 16,
        letterSpacing: -0.8,
        height: 1,
      ),
    );
  }
}
