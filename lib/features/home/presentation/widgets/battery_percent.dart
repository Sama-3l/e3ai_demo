import 'package:e3ai/constants/theme_extensions.dart';
import 'package:e3ai/features/home/presentation/widgets/data_text.dart';
import 'package:flutter/material.dart';

class BatteryPercent extends StatelessWidget {
  const BatteryPercent({
    super.key,
    required this.percent,
    this.charging = false,
  });

  final double percent;
  final bool charging;

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(8),
      child: Container(
        height: 50,
        decoration: BoxDecoration(
          border: Border.all(
            width: 1,
            color: charging
                ? AppColors.electricGreen
                : percent <= 0.2
                ? AppColors.priorityRed
                : AppColors.defaultWhite,
          ),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Stack(
          children: [
            // Background text (always visible, white)
            Padding(
              padding: const EdgeInsets.only(left: 4.0),
              child: Center(
                child: DataText(
                  data: "${(percent * 100).round()}",
                  unit: "%",
                  color: AppColors.defaultWhite,
                ),
              ),
            ),

            // Foreground filled area with clipping
            FractionallySizedBox(
              widthFactor: percent,
              alignment: Alignment.centerLeft,
              child: ClipRRect(
                borderRadius: BorderRadius.circular(7),
                child: Container(
                  color: charging
                      ? AppColors.electricGreen
                      : percent <= 0.2
                      ? AppColors.priorityRed
                      : AppColors.defaultWhite,
                  child: Padding(
                    padding: const EdgeInsets.only(left: 4.0),
                    child: Align(
                      // 👈 constrain alignment
                      alignment: Alignment.centerLeft,
                      child: OverflowBox(
                        alignment: Alignment.centerLeft,
                        minWidth: 0,
                        maxWidth: double.infinity, // allow full text to layout
                        child: DataText(
                          data: "${(percent * 100).round()}",
                          unit: "%",
                          color: charging
                              ? AppColors.background
                              : percent <= 0.2
                              ? AppColors.defaultWhite
                              : AppColors.background,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
