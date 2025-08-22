import 'package:e3ai/constants/theme_extensions.dart';
import 'package:e3ai/features/home/presentation/widgets/button.dart';
import 'package:e3ai/features/map/business_logic/cubits/ToggleChargeType/toggle_charge_type_cubit.dart';
import 'package:e3ai/features/map/presentation/screens/charging_map.dart';
import 'package:e3ai/features/map/presentation/screens/trip_map.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class FullScreenMap extends StatelessWidget {
  const FullScreenMap({
    super.key,
    required this.currentLocation,
    this.charging = false,
  });

  final LatLng? currentLocation;
  final bool charging;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocBuilder<ToggleChargeTypeCubit, ToggleChargeTypeState>(
        builder: (context, state) {
          return Stack(
            children: [
              charging
                  ? ChargerMap(
                      currentLocation: currentLocation,
                      showBattons: state.showBatton,
                      showCharger: state.showCharger,
                    )
                  : TripMap(currentLocation: currentLocation), // fullscreen map
              Positioned(
                top: 40,
                left: 16,
                child: CircleAvatar(
                  backgroundColor: Colors.black54,
                  child: IconButton(
                    icon: const Icon(Icons.close, color: Colors.white),
                    onPressed: () => Navigator.pop(context),
                  ),
                ),
              ),

              if (charging) ...[
                Positioned(
                  bottom: 32,
                  left: 0,
                  right: 0,
                  child: Padding(
                    padding: const EdgeInsets.symmetric(horizontal: 16.0),
                    child: Row(
                      children: [
                        Expanded(
                          child: CustomButton(
                            buttonTitle: "Charging Stations",
                            icon: "charging",
                            filled: false,
                            color: AppColors.electricGreen,
                            onTap: () => context
                                .read<ToggleChargeTypeCubit>()
                                .toggle(state.showBatton, !state.showCharger),
                            isOn: state.showCharger,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: CustomButton(
                            buttonTitle: "Batton Stations",
                            icon: "batton",
                            activeIcon: "batton_map_on",
                            filled: false,
                            color: AppColors.featureYellow,
                            onTap: () => context
                                .read<ToggleChargeTypeCubit>()
                                .toggle(!state.showBatton, state.showCharger),
                            isOn: state.showBatton,
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ],
          );
        },
      ),
    );
  }
}
