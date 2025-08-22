import 'package:e3ai/constants/theme_extensions.dart';
import 'package:e3ai/features/home/presentation/business_logic/cubits/VehicleButtonCubit/vehicle_button_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';

class VehicleControlButton extends StatelessWidget {
  const VehicleControlButton({
    super.key,
    required this.inactiveColor,
    required this.activeColor,
    this.sos = false,
    required this.button,
  });

  final Color inactiveColor;
  final Color activeColor;
  final bool sos;
  final String button;

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<VehicleButtonCubit, bool>(
      builder: (context, isOn) {
        return InkWell(
          customBorder: const CircleBorder(),
          onTap: () => context.read<VehicleButtonCubit>().toggle(),
          child: Container(
            width: 56,
            height: 56,
            decoration: BoxDecoration(
              color: sos
                  ? isOn
                        ? AppColors.priorityRed
                        : AppColors.onSurfaceBlack
                  : AppColors.onSurfaceBlack,
              border: Border.all(
                width: 0.4,
                color: sos
                    ? AppColors.priorityRed
                    : isOn
                    ? activeColor
                    : AppColors.defaultWhite,
              ),
              borderRadius: BorderRadius.circular(56),
              boxShadow: isOn
                  ? [
                      BoxShadow(
                        color: (sos ? AppColors.priorityRed : activeColor)
                            .withValues(alpha: 0.6),
                        blurRadius: 30,
                        spreadRadius: -5,
                        offset: const Offset(0, 4),
                      ),
                    ]
                  : sos
                  ? [
                      BoxShadow(
                        color: (sos ? AppColors.priorityRed : activeColor)
                            .withValues(alpha: 0.6),
                        blurRadius: 30,
                        spreadRadius: -5,
                        offset: const Offset(0, 4),
                      ),
                    ]
                  : [],
            ),
            child: Center(
              child: sos
                  ? Text(
                      "SOS",
                      style: TextStyles.juraBold.copyWith(
                        fontSize: 16,
                        letterSpacing: -0.8,
                        color: isOn
                            ? AppColors.background
                            : AppColors.priorityRed,
                      ),
                    )
                  : SvgPicture.asset(
                      "assets/svgs/${button}_${isOn ? "on" : "off"}.svg",
                      height: 16,
                    ),
            ),
          ),
        );
      },
    );
  }
}
