import 'package:e3ai/constants/theme_extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class CustomButton extends StatelessWidget {
  const CustomButton({
    super.key,
    required this.buttonTitle,
    required this.icon,
    this.activeIcon,
    required this.filled,
    required this.color,
    required this.isOn,
    this.hornButton = false,
    required this.onTap,
  });

  final String buttonTitle;
  final String icon;
  final String? activeIcon;
  final bool filled;
  final bool isOn;
  final Color color;
  final bool hornButton;
  final Function() onTap;

  @override
  Widget build(BuildContext context) {
    if (hornButton) {
      return ElevatedButton(
        onPressed: () {
          onTap();
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: isOn ? color : AppColors.onSurfaceBlack,
          shape: RoundedRectangleBorder(
            side: BorderSide(color: color),
            borderRadius: BorderRadiusGeometry.circular(8),
          ),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Text(
              buttonTitle.toUpperCase(),
              style: TextStyles.juraBold.copyWith(
                fontSize: 8,
                color: isOn ? AppColors.background : color,
                letterSpacing: -0.5,
              ),
            ),
            const SizedBox(width: 4),
            SvgPicture.asset(
              "assets/svgs/${isOn ? "horn_on" : "horn_off"}.svg",
              height: 8,
              width: 8,
            ),
          ],
        ),
      );
    } else if (filled) {
      return ElevatedButton(
        onPressed: () {
          onTap();
        },
        style: ElevatedButton.styleFrom(
          backgroundColor: filled ? color : AppColors.onSurfaceBlack,
          side: BorderSide(color: color),
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadiusGeometry.circular(8),
          ),
        ),
        child: Center(
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                buttonTitle.toUpperCase(),
                style: TextStyles.juraBold.copyWith(
                  fontSize: 8,
                  color: filled ? AppColors.background : color,
                  letterSpacing: -0.5,
                ),
              ),
              const SizedBox(width: 4),
              SvgPicture.asset("assets/svgs/$icon.svg", height: 8, width: 8),
            ],
          ),
        ),
      );
    }
    return ElevatedButton(
      onPressed: () {
        onTap();
      },
      style: ElevatedButton.styleFrom(
        backgroundColor: isOn ? color : AppColors.onSurfaceBlack,
        side: BorderSide(color: color),
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadiusGeometry.circular(8),
        ),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            buttonTitle.toUpperCase(),
            style: TextStyles.juraBold.copyWith(
              fontSize: 8,
              color: isOn ? AppColors.background : color,
              letterSpacing: -0.5,
            ),
          ),
          const SizedBox(width: 4),
          activeIcon == null
              ? SvgPicture.asset(
                  "assets/svgs/$icon.svg",
                  height: 8,
                  width: 8,
                  color: isOn ? AppColors.background : color,
                )
              : SvgPicture.asset(
                  "assets/svgs/${isOn ? activeIcon : icon}.svg",
                  height: 8,
                  width: 8,
                ),
        ],
      ),
    );
  }
}
