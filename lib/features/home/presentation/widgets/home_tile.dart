import 'package:e3ai/constants/enums.dart';
import 'package:e3ai/constants/theme_extensions.dart';
import 'package:e3ai/features/home/presentation/widgets/section_heading.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';

class HomeTile extends StatelessWidget {
  const HomeTile({
    super.key,
    required this.title,
    this.sectionPage = false,
    required this.bottomWidget,
    required this.appState,
    this.chargingCard = false,
    this.info,
  });

  final String title;
  final bool sectionPage;
  final Widget bottomWidget;
  final AppState appState;
  final bool chargingCard;
  final Function()? info;

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 150,
      decoration: BoxDecoration(
        color: AppColors.onSurfaceBlack,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Padding(
        padding: const EdgeInsets.all(12),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              crossAxisAlignment: info != null
                  ? CrossAxisAlignment.start
                  : CrossAxisAlignment.center,
              children: [
                chargingCard
                    ? SectionHeading(title: title)
                    : Expanded(child: SectionHeading(title: title)),

                if (chargingCard && appState == AppState.charging)
                  Padding(
                    padding: EdgeInsetsGeometry.only(left: 8),
                    child: Icon(
                      CupertinoIcons.bolt_circle_fill,
                      color: AppColors.electricGreen,
                      size: 12,
                    ),
                  ),

                if (info != null)
                  Icon(
                    CupertinoIcons.info_circle,
                    color: AppColors.secondaryWhite,
                    size: 12,
                  ),

                if (sectionPage) ...[
                  Spacer(),
                  Icon(
                    Icons.chevron_right,
                    size: 16,
                    color: AppColors.defaultWhite,
                  ),
                ],
              ],
            ),
            Spacer(),
            bottomWidget,
          ],
        ),
      ),
    );
  }
}
