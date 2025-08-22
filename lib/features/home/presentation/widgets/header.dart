import 'package:e3ai/features/home/presentation/widgets/vehicle_drop_down.dart';
import 'package:e3ai/features/login/presentation/business_logic/cubits/cubit/auth_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/flutter_svg.dart';

class Header extends StatelessWidget {
  const Header({super.key, required this.currUser});

  final Map<String, dynamic> currUser;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        VehicleDropdown(currUser: currUser),
        Spacer(),
        InkWell(
          onTap: () {
            context.read<AuthCubit>().signOut();
          },
          child: SvgPicture.asset(
            "assets/logo/e3ai_logo.svg",
            height: 40,
            width: 40,
          ),
        ),
      ],
    );
  }
}
