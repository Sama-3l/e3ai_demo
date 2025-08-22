import 'dart:math';

import 'package:bloc/bloc.dart';
import 'package:e3ai/features/map/business_logic/cubits/MapCubit/map_state.dart';
import 'package:e3ai/features/map/data/map_data.dart';
import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';

class MapCubit extends Cubit<MapState> {
  MapCubit() : super(const MapState());

  Future<void> loadMapTheme(BuildContext context) async {
    final theme = await DefaultAssetBundle.of(
      context,
    ).loadString("assets/json/map_style.json");
    emit(state.copyWith(mapTheme: theme));
  }

  Future<void> loadCustomIcons() async {
    final chargerIcon = await BitmapDescriptor.asset(
      const ImageConfiguration(size: Size(16, 16)),
      "assets/logo/charger.png",
    );

    final battonIcon = await BitmapDescriptor.asset(
      const ImageConfiguration(size: Size(16, 16)),
      "assets/logo/batton.png",
    );

    emit(state.copyWith(chargerIcon: chargerIcon, battonIcon: battonIcon));
  }

  Future<void> generateMarkers() async {
    final battonMarkers = battonData.map((item) {
      return Marker(
        markerId: MarkerId(item["seq"].toString()),
        position: LatLng(item["lat"] as double, item["lng"] as double),
        icon: state.battonIcon,
        infoWindow: InfoWindow(title: item["name"].toString()),
      );
    }).toSet();

    final chargeMarkers = battonData.map((item) {
      return Marker(
        markerId: MarkerId(((item["seq"] as int) + 1000).toString()),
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
        icon: state.chargerIcon,
        infoWindow: InfoWindow(title: item["name"].toString()),
      );
    }).toSet();

    emit(
      state.copyWith(
        battonMarkers: battonMarkers,
        chargerMarkers: chargeMarkers,
      ),
    );
  }
}
