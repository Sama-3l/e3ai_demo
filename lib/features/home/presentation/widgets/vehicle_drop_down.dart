import 'package:e3ai/constants/theme_extensions.dart';
import 'package:e3ai/features/home/data/users.dart';
import 'package:e3ai/features/home/presentation/business_logic/cubits/UserCubit/user_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class VehicleDropdown extends StatefulWidget {
  const VehicleDropdown({super.key, required this.currUser});

  final Map<String, dynamic> currUser;

  @override
  State<VehicleDropdown> createState() => _VehicleDropdownState();
}

class _VehicleDropdownState extends State<VehicleDropdown> {
  String selectedVehicle = users[0]["name"];

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        DropdownButtonHideUnderline(
          child: DropdownButton<String>(
            value: selectedVehicle,
            dropdownColor: Colors.black,
            isDense: true,
            icon: const SizedBox.shrink(), // Remove default icon
            items: users.map((vehicle) {
              return DropdownMenuItem(
                value: (vehicle["name"] as String),
                child: Text(
                  "${(vehicle["name"] as String)}'s vehicle",
                  style: TextStyles.juraBold.defaultWhite.copyWith(
                    fontSize: 16,
                  ),
                ),
              );
            }).toList(),
            onChanged: (value) {
              if (value != null) {
                setState(() {
                  selectedVehicle = value;
                });
                context.read<UserCubit>().changeUser(
                  users.where((e) => e["name"] == value).first,
                );
              }
            },
            selectedItemBuilder: (context) {
              // This lets you customize how the selected value looks
              return users.map((vehicle) {
                return Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Text(
                      "${(vehicle["name"] as String)}'s vehicle",
                      style: TextStyles.juraBold.defaultWhite.copyWith(
                        fontSize: 16,
                      ),
                    ),
                    const SizedBox(width: 4),
                    Icon(
                      Icons.keyboard_arrow_down_sharp,
                      size: 16,
                      color: AppColors.defaultWhite,
                    ),
                  ],
                );
              }).toList();
            },
          ),
        ),
        const SizedBox(height: 4),
        Text(
          (widget.currUser["vehicleModel"] as String).toUpperCase(),
          style: TextStyles.juraLight.defaultWhite.copyWith(fontSize: 16),
        ),
      ],
    );
  }
}
