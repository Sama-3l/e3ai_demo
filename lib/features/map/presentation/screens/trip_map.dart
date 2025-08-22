import 'dart:async';
import 'dart:ui';
import 'package:e3ai/constants/theme_extensions.dart';
import 'package:e3ai/features/map/business_logic/cubits/LocationCubit/location_cubit.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class TripMap extends StatefulWidget {
  const TripMap({super.key, required this.currentLocation});

  final LatLng? currentLocation;

  @override
  State<TripMap> createState() => _TripMapState();
}

class _TripMapState extends State<TripMap> {
  final Completer<GoogleMapController> _completer = Completer();
  String? mapTheme;
  LatLng? get _currentLatLng => widget.currentLocation;
  Marker? _userMarker;
  BitmapDescriptor? _userIcon;

  Future<void> _setUserMarker(LatLng pos) async {
    _userIcon ??= await _createUserCircleMarker();
    setState(() {
      _userMarker = Marker(
        markerId: const MarkerId("user"),
        position: pos,
        icon: _userIcon!,
      );
    });
  }

  Future<BitmapDescriptor> _createUserCircleMarker() async {
    final pictureRecorder = PictureRecorder();
    final canvas = Canvas(pictureRecorder);
    final paint1 = Paint()..color = AppColors.electricGreen.withOpacity(0.3);
    final paint2 = Paint()..color = AppColors.electricGreen;

    // Outer transparent circle
    canvas.drawCircle(const Offset(50, 50), 50, paint1);
    // Inner solid circle
    canvas.drawCircle(const Offset(50, 50), 20, paint2);

    final img = await pictureRecorder.endRecording().toImage(100, 100);
    final data = await img.toByteData(format: ImageByteFormat.png);

    return BitmapDescriptor.fromBytes(data!.buffer.asUint8List());
  }

  @override
  void initState() {
    // TODO: implement initState
    super.initState();
    if (_currentLatLng != null) animateMap(_currentLatLng!);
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

  Future<void> animateMap(LatLng pos) async {
    final controller = await _completer.future;
    await _setUserMarker(pos);
    controller.animateCamera(CameraUpdate.newLatLngZoom(pos, 15.5));
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<LocationCubit, LocationState>(
      listenWhen: (prev, curr) => prev.position != curr.position,
      listener: (context, state) {
        if (state.position != null) {
          animateMap(state.position!);
        }
      },
      child: BlocBuilder<LocationCubit, LocationState>(
        builder: (context, state) {
          return GoogleMap(
            liteModeEnabled: true,
            myLocationButtonEnabled: false,
            initialCameraPosition: CameraPosition(
              target: state.position ?? const LatLng(28.6139, 77.2090),
              zoom: 14,
            ),
            markers: {
              // Marker(
              //   markerId: MarkerId("main"),
              //   position: _currentLatLng ?? LatLng(28.6139, 77.2090),
              // ),
              if (_userMarker != null) _userMarker!,
            },
            onMapCreated: (controller) async {
              _completer.complete(controller);

              if (mapTheme != null && mapTheme!.isNotEmpty) {
                await controller.setMapStyle(mapTheme);
              }
            },
          );
        },
      ),
    );
  }
}
