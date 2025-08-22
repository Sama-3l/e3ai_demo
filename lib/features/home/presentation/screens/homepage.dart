import 'dart:async';
import 'package:e3ai/constants/enums.dart';
import 'package:e3ai/constants/methods.dart';
import 'package:e3ai/constants/strings.dart';
import 'package:e3ai/constants/theme_extensions.dart';
import 'package:e3ai/features/home/presentation/business_logic/cubits/HornButtonCubit/horn_button_cubit.dart';
import 'package:e3ai/features/home/presentation/business_logic/cubits/UserCubit/user_cubit.dart';
import 'package:e3ai/features/home/presentation/business_logic/cubits/VehicleButtonCubit/vehicle_button_cubit.dart';
import 'package:e3ai/features/home/presentation/widgets/battery_percent.dart';
import 'package:e3ai/features/home/presentation/widgets/button.dart';
import 'package:e3ai/features/home/presentation/widgets/data_text.dart';
import 'package:e3ai/features/home/presentation/widgets/header.dart';
import 'package:e3ai/features/home/presentation/widgets/home_tile.dart';
import 'package:e3ai/features/home/presentation/widgets/image_component.dart';
import 'package:e3ai/features/home/presentation/widgets/section_heading.dart';
import 'package:e3ai/features/home/presentation/widgets/vehicle_control_button.dart';
import 'package:e3ai/features/home/presentation/business_logic/blocs/BatteryTestBloc/battery_test_bloc.dart';
import 'package:e3ai/features/map/business_logic/cubits/LocationCubit/location_cubit.dart';
import 'package:e3ai/features/map/business_logic/cubits/ToggleChargeType/toggle_charge_type_cubit.dart';
import 'package:e3ai/features/map/presentation/screens/charging_map.dart';
import 'package:e3ai/features/map/presentation/screens/full_screen_map.dart';
import 'package:e3ai/features/map/presentation/screens/trip_map.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:location/location.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key, required this.appState});

  final AppState appState;

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> with TickerProviderStateMixin {
  late AnimationController _imageController;
  late Animation<double> _imageOpacity;
  late Animation<double> _imageScale;
  LatLng? _currentLatLng;
  String mapTheme = "";

  // 5 -> Number of children in the ListView that animate up
  final List<bool> _visibleItems = List.generate(5, (_) => false);

  void getCurrentLocation(BuildContext context) async {
    Location location = Location();

    location.getLocation().then((loc) {
      final pos = LatLng(loc.latitude!, loc.longitude!);
      _currentLatLng = pos;
      context.read<LocationCubit>().updateLocation(pos); // <--- push to bloc
    });
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // load style safely here
    DefaultAssetBundle.of(
      context,
    ).loadString("assets/json/map_style.json").then((themeValue) {
      mapTheme = themeValue;
    });
  }

  void _runAnimations() {
    // Reset staggered list
    for (int i = 0; i < _visibleItems.length; i++) {
      _visibleItems[i] = false;
    }

    // Image animation
    _imageController.forward(from: 0);

    // Staggered list animation
    for (int i = 0; i < _visibleItems.length; i++) {
      Future.delayed(Duration(milliseconds: 250 * (i + 1)), () {
        if (mounted) {
          setState(() {
            _visibleItems[i] = true;
          });
        }
      });
    }
  }

  @override
  void initState() {
    super.initState();

    getCurrentLocation(context);

    // Image fade + scale animation
    _imageController = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1000),
    );
    _imageOpacity = CurvedAnimation(
      parent: _imageController,
      curve: Curves.easeIn,
    );
    _imageScale = Tween<double>(begin: 0.7, end: 1.0).animate(
      CurvedAnimation(parent: _imageController, curve: Curves.easeOutBack),
    );
    _imageController.forward();

    // Staggered list items animation
    for (int i = 0; i < _visibleItems.length; i++) {
      Future.delayed(Duration(milliseconds: 250 * (i + 1)), () {
        if (mounted) {
          setState(() {
            _visibleItems[i] = true;
          });
        }
      });
    }
  }

  @override
  void dispose() {
    _imageController.dispose();
    super.dispose();
  }

  Widget _animatedItem(int index, Widget child) {
    return AnimatedSlide(
      duration: const Duration(milliseconds: 600),
      curve: Curves.easeOut,
      offset: _visibleItems[index] ? Offset.zero : const Offset(0, 1),
      child: AnimatedOpacity(
        duration: const Duration(milliseconds: 600),
        opacity: _visibleItems[index] ? 1 : 0,
        child: child,
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final appState = widget.appState;

    return BlocListener<UserCubit, Map<String, dynamic>>(
      listener: (context, state) {
        // Trigger animations whenever the cubit emits a new state
        _runAnimations();
      },
      child: BlocBuilder<UserCubit, Map<String, dynamic>>(
        builder: (context, currUser) {
          // WidgetsBinding.instance.addPostFrameCallback((_) {
          //   _runAnimations();
          // });
          return Scaffold(
            backgroundColor: AppColors.background,
            body: SafeArea(
              bottom: false,
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 16.0),
                child: Column(
                  children: [
                    Header(currUser: currUser),
                    Expanded(
                      child: ListView(
                        children: [
                          // Animated Image
                          ScaleTransition(
                            scale: _imageScale,
                            child: FadeTransition(
                              opacity: _imageOpacity,
                              child: ImageComponent(
                                vehicle: currUser["vehicleModel"],
                              ),
                            ),
                          ),
                          const SizedBox(height: 16),

                          // Vehicle Control Buttons
                          _animatedItem(
                            0,
                            Padding(
                              padding: const EdgeInsets.only(bottom: 16.0),
                              child: Row(
                                mainAxisAlignment:
                                    MainAxisAlignment.spaceEvenly,
                                children: [
                                  BlocProvider(
                                    create: (context) => VehicleButtonCubit(),
                                    child: VehicleControlButton(
                                      inactiveColor: AppColors.defaultWhite,
                                      activeColor: AppColors.headlightBlue,
                                      button: "headlight",
                                    ),
                                  ),
                                  BlocProvider(
                                    create: (context) => VehicleButtonCubit(),
                                    child: VehicleControlButton(
                                      inactiveColor: AppColors.defaultWhite,
                                      activeColor: AppColors.featureYellow,
                                      button: "boot",
                                    ),
                                  ),
                                  BlocProvider(
                                    create: (context) => VehicleButtonCubit(),
                                    child: VehicleControlButton(
                                      inactiveColor: AppColors.defaultWhite,
                                      activeColor: AppColors.priorityRed,
                                      sos: true,
                                      button: "",
                                    ),
                                  ),
                                ],
                              ),
                            ),
                          ),

                          // Battery & Range
                          _animatedItem(
                            1,
                            BlocProvider(
                              create: (_) => BatteryTestBloc(
                                startCharging: appState == AppState.charging,
                              ),
                              child:
                                  BlocBuilder<
                                    BatteryTestBloc,
                                    BatteryTestState
                                  >(
                                    builder: (context, state) {
                                      return Row(
                                        children: [
                                          Expanded(
                                            child: Container(
                                              decoration: BoxDecoration(
                                                border: Border.all(
                                                  color:
                                                      appState ==
                                                          AppState.notCharging
                                                      ? state.percent <= 0.2
                                                            ? AppColors
                                                                  .priorityRed
                                                            : Colors.transparent
                                                      : appState ==
                                                            AppState.charging
                                                      ? AppColors.electricGreen
                                                      : state.percent <= 0.2
                                                      ? AppColors.priorityRed
                                                      : Colors.transparent,
                                                ),
                                                borderRadius:
                                                    BorderRadius.circular(16),
                                                boxShadow:
                                                    appState ==
                                                        AppState.charging
                                                    ? [
                                                        BoxShadow(
                                                          color: AppColors
                                                              .electricGreen
                                                              .withValues(
                                                                alpha: 0.8,
                                                              ),
                                                          blurRadius: 30,
                                                          spreadRadius: -5,
                                                          offset: const Offset(
                                                            0,
                                                            4,
                                                          ),
                                                        ),
                                                      ]
                                                    : state.percent <= 0.2
                                                    ? [
                                                        BoxShadow(
                                                          color: AppColors
                                                              .priorityRed
                                                              .withValues(
                                                                alpha: 0.8,
                                                              ),
                                                          blurRadius: 30,
                                                          spreadRadius: -5,
                                                          offset: const Offset(
                                                            0,
                                                            4,
                                                          ),
                                                        ),
                                                      ]
                                                    : [],
                                              ),
                                              child: HomeTile(
                                                title: StringConstants.battery,
                                                chargingCard: true,
                                                sectionPage: true,
                                                appState: appState,
                                                bottomWidget:
                                                    FractionallySizedBox(
                                                      alignment:
                                                          Alignment.centerLeft,
                                                      widthFactor: 0.8,
                                                      child: BatteryPercent(
                                                        percent: state.percent,
                                                        charging:
                                                            state.isCharging,
                                                      ),
                                                    ),
                                              ),
                                            ),
                                          ),
                                          const SizedBox(width: 8),
                                          Expanded(
                                            child: HomeTile(
                                              title: "Current Vehicle Range",
                                              appState: appState,
                                              bottomWidget: DataText(
                                                data: Methods.formatNumber(
                                                  (currUser["maxRange"]
                                                          as int) *
                                                      state.percent,
                                                ),
                                                unit: "kms",
                                                color: AppColors.defaultWhite,
                                              ),
                                            ),
                                          ),
                                        ],
                                      );
                                    },
                                  ),
                            ),
                          ),
                          const SizedBox(height: 8),

                          // Current Location
                          _animatedItem(
                            2,
                            Container(
                              height: 150,
                              decoration: BoxDecoration(
                                color: AppColors.onSurfaceBlack,
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(12),
                                child: Row(
                                  children: [
                                    Expanded(
                                      child: Column(
                                        crossAxisAlignment:
                                            CrossAxisAlignment.start,
                                        children: [
                                          SectionHeading(
                                            title:
                                                StringConstants.currentLocation,
                                          ),
                                          const Spacer(),
                                          Text(
                                            "HOME",
                                            style: TextStyles
                                                .juraBold
                                                .defaultWhite
                                                .copyWith(
                                                  fontSize: 12,
                                                  letterSpacing: -0.6,
                                                  height: 1,
                                                ),
                                          ),
                                          const SizedBox(height: 8),
                                          Text(
                                            "3/160, Vishwas Khand, Gomti nagar, Lucknow",
                                            softWrap: true,
                                            maxLines: 3,
                                            style: TextStyles
                                                .juraLight
                                                .defaultWhite
                                                .copyWith(
                                                  fontSize: 12,
                                                  height: 1,
                                                ),
                                          ),
                                        ],
                                      ),
                                    ),
                                    const SizedBox(width: 16),
                                    Expanded(
                                      child: ClipRRect(
                                        borderRadius: BorderRadius.circular(8),
                                        child: Stack(
                                          children: [
                                            TripMap(
                                              currentLocation: _currentLatLng,
                                            ), // small map preview
                                            // Fullscreen button overlay
                                            Positioned(
                                              bottom: 4,
                                              right: 4,
                                              child: GestureDetector(
                                                onTap: () {
                                                  Navigator.of(context).push(
                                                    MaterialPageRoute(
                                                      builder: (_) =>
                                                          FullScreenMap(
                                                            currentLocation:
                                                                _currentLatLng,
                                                          ),
                                                    ),
                                                  );
                                                },
                                                child: Container(
                                                  padding: const EdgeInsets.all(
                                                    6,
                                                  ),
                                                  decoration: BoxDecoration(
                                                    color: Colors.black54,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          8,
                                                        ),
                                                  ),
                                                  child: const Icon(
                                                    Icons.fullscreen,
                                                    color: Colors.white,
                                                    size: 20,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(height: 8),

                          // Horn + Diagnostics
                          _animatedItem(
                            3,
                            Row(
                              children: [
                                Expanded(
                                  child: HomeTile(
                                    title: "find\nmy vehicle",
                                    appState: appState,
                                    info: () {},
                                    bottomWidget:
                                        BlocBuilder<
                                          HornButtonCubit,
                                          HornButtonState
                                        >(
                                          builder: (context, state) {
                                            return Column(
                                              children: [
                                                if (state.isOn)
                                                  Padding(
                                                    padding:
                                                        const EdgeInsets.only(
                                                          bottom: 4.0,
                                                        ),
                                                    child: DataText(
                                                      data:
                                                          "Timer: ${state.secondsLeft}",
                                                      unit: "s",
                                                      color: AppColors
                                                          .featureYellow,
                                                      dataFontSize: 10,
                                                      unitFontSize: 8,
                                                      letterSpacing: 0.05,
                                                    ),
                                                  ),
                                                CustomButton(
                                                  buttonTitle: "Blow Horn",
                                                  icon: "horn",
                                                  filled: true,
                                                  isOn: state.isOn,
                                                  hornButton: true,
                                                  color:
                                                      AppColors.featureYellow,
                                                  onTap: () => context
                                                      .read<HornButtonCubit>()
                                                      .press(),
                                                ),
                                              ],
                                            );
                                          },
                                        ),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: HomeTile(
                                    title: StringConstants.vehicleDiagnostics,
                                    appState: appState,
                                    bottomWidget: CustomButton(
                                      buttonTitle: "Run Diagnostics",
                                      icon: "gear",
                                      filled: false,
                                      color: AppColors.electricGreen,
                                      onTap: () {},
                                      isOn: false,
                                    ),
                                  ),
                                ),
                              ],
                            ),
                          ),
                          const SizedBox(height: 8),

                          // Charge Section
                          _animatedItem(
                            4,
                            Container(
                              height: 200,
                              decoration: BoxDecoration(
                                color: AppColors.onSurfaceBlack,
                                borderRadius: BorderRadius.circular(16),
                              ),
                              child: Padding(
                                padding: const EdgeInsets.all(12),
                                child: Row(
                                  children: [
                                    BlocBuilder<
                                      ToggleChargeTypeCubit,
                                      ToggleChargeTypeState
                                    >(
                                      builder: (context, state) {
                                        return Expanded(
                                          child: Column(
                                            crossAxisAlignment:
                                                CrossAxisAlignment.start,
                                            children: [
                                              SectionHeading(
                                                title:
                                                    StringConstants.chargeMyEv,
                                              ),
                                              const Spacer(),
                                              CustomButton(
                                                buttonTitle:
                                                    "Charging Stations",
                                                icon: "charging",
                                                filled: false,
                                                color: AppColors.electricGreen,
                                                onTap: () {
                                                  context
                                                      .read<
                                                        ToggleChargeTypeCubit
                                                      >()
                                                      .toggle(false, true);
                                                  Navigator.of(context).push(
                                                    MaterialPageRoute(
                                                      builder: (_) =>
                                                          FullScreenMap(
                                                            charging: true,
                                                            currentLocation:
                                                                _currentLatLng,
                                                          ),
                                                    ),
                                                  );
                                                },
                                                isOn: state.showCharger,
                                              ),
                                              const SizedBox(height: 4),
                                              CustomButton(
                                                buttonTitle: StringConstants
                                                    .battonStations,
                                                icon: "batton",
                                                filled: false,
                                                color: AppColors.featureYellow,
                                                activeIcon: "batton_map_on",
                                                onTap: () {
                                                  context
                                                      .read<
                                                        ToggleChargeTypeCubit
                                                      >()
                                                      .toggle(true, false);
                                                  Navigator.of(context).push(
                                                    MaterialPageRoute(
                                                      builder: (_) =>
                                                          FullScreenMap(
                                                            charging: true,
                                                            currentLocation:
                                                                _currentLatLng,
                                                          ),
                                                    ),
                                                  );
                                                },
                                                isOn: state.showBatton,
                                              ),
                                            ],
                                          ),
                                        );
                                      },
                                    ),
                                    const SizedBox(width: 16),
                                    Expanded(
                                      child: ClipRRect(
                                        borderRadius: BorderRadius.circular(8),
                                        child: Stack(
                                          children: [
                                            BlocBuilder<
                                              ToggleChargeTypeCubit,
                                              ToggleChargeTypeState
                                            >(
                                              builder: (context, state) {
                                                return ChargerMap(
                                                  currentLocation:
                                                      _currentLatLng,
                                                  showBattons: state.showBatton,
                                                  showCharger:
                                                      state.showCharger,
                                                  zoomLevel: 12,
                                                );
                                              },
                                            ), // small map preview
                                            // Fullscreen button overlay
                                            Positioned(
                                              bottom: 4,
                                              right: 4,
                                              child: GestureDetector(
                                                onTap: () {
                                                  Navigator.of(context).push(
                                                    MaterialPageRoute(
                                                      builder: (_) =>
                                                          FullScreenMap(
                                                            charging: true,
                                                            currentLocation:
                                                                _currentLatLng,
                                                          ),
                                                    ),
                                                  );
                                                },
                                                child: Container(
                                                  padding: const EdgeInsets.all(
                                                    6,
                                                  ),
                                                  decoration: BoxDecoration(
                                                    color: Colors.black54,
                                                    borderRadius:
                                                        BorderRadius.circular(
                                                          8,
                                                        ),
                                                  ),
                                                  child: const Icon(
                                                    Icons.fullscreen,
                                                    color: Colors.white,
                                                    size: 20,
                                                  ),
                                                ),
                                              ),
                                            ),
                                          ],
                                        ),
                                      ),
                                    ),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        },
      ),
    );
  }
}
