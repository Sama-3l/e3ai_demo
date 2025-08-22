import 'dart:async';
import 'dart:math';
import 'package:e3ai/features/map/data/map_data.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class ChargerMap extends StatefulWidget {
  const ChargerMap({
    super.key,
    required this.currentLocation,
    this.showBattons = true,
    this.showCharger = true,
    this.zoomLevel = 14,
  });

  final LatLng? currentLocation;
  final bool showBattons;
  final bool showCharger;
  final double zoomLevel;

  @override
  State<ChargerMap> createState() => ChargerMapState();
}

class ChargerMapState extends State<ChargerMap> {
  final Completer<GoogleMapController> _completer = Completer();
  String? mapTheme;
  LatLng? get _currentLatLng => widget.currentLocation;
  BitmapDescriptor _chargerIcon = BitmapDescriptor.defaultMarker;
  BitmapDescriptor _battonIcon = BitmapDescriptor.defaultMarker;

  // Future<void> _setUserMarker(LatLng pos) async {
  //   await _createUserCircleMarker();
  // }

  Future<void> setCustomMarkerIcon() async {
    final chargerIcon = await BitmapDescriptor.asset(
      const ImageConfiguration(size: Size(16, 16)),
      "assets/logo/charger.png",
    );

    final battonIcon = await BitmapDescriptor.asset(
      const ImageConfiguration(size: Size(16, 16)),
      "assets/logo/batton.png",
    );

    if (mounted) {
      setState(() {
        _chargerIcon = chargerIcon;
        _battonIcon = battonIcon;
      });
    }
  }

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    // Load map style
    DefaultAssetBundle.of(
      context,
    ).loadString("assets/json/map_style.json").then((themeValue) {
      mapTheme = themeValue;
    });
  }

  @override
  void initState() {
    super.initState();
    // _initIcons();
    WidgetsBinding.instance.addPostFrameCallback((_) {
      setCustomMarkerIcon();
    });
  }

  void animateMap() async {
    if (_currentLatLng != null) {
      final controller = await _completer.future;
      // _setUserMarker(_currentLatLng!);
      controller.animateCamera(
        CameraUpdate.newLatLngZoom(_currentLatLng!, 15.5),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    // Charger markers
    final battonMarkers = battonData.map((item) {
      return Marker(
        markerId: MarkerId(item["seq"].toString()),
        position: LatLng(item["lat"] as double, item["lng"] as double),
        icon: _battonIcon,
        infoWindow: InfoWindow(title: item["name"].toString()),
      );
    }).toSet();

    final chargeMarkers = battonData.map((item) {
      return Marker(
        markerId: MarkerId(((item["seq"] as int) + 1000).toString()),
        // markerId: MarkerId(((item["seq"] as int) + 200).toString()),
        position: LatLng(
          (item["lat"] as double) +
              (Random().nextBool()
                  ? -Random().nextDouble() * 0.03
                  : Random().nextDouble() * 0.03),
          (item["lng"] as double) +
              (Random().nextBool()
                  ? -Random().nextDouble() * 0.03
                  : Random().nextDouble() * 0.03),
        ),
        icon: _chargerIcon,
        infoWindow: InfoWindow(title: item["name"].toString()),
      );
    }).toSet();
    return GoogleMap(
      liteModeEnabled: true,
      myLocationButtonEnabled: false,
      initialCameraPosition: CameraPosition(
        target: LatLng(
          battonData.first["lat"] as double,
          battonData.first["lng"] as double,
        ), // Default - New Delhi
        zoom: 14,
      ),
      markers: widget.showBattons && widget.showCharger
          ? {...battonMarkers, ...chargeMarkers}
          : widget.showBattons
          ? {...battonMarkers}
          : widget.showCharger
          ? {...chargeMarkers}
          : {},
      onMapCreated: (controller) async {
        _completer.complete(controller);

        if (mapTheme != null && mapTheme!.isNotEmpty) {
          await controller.setMapStyle(mapTheme);
        }
      },
    );
  }
}
