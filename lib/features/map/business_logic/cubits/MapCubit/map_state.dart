import 'package:google_maps_flutter/google_maps_flutter.dart';

class MapState {
  final Set<Marker> chargerMarkers;
  final Set<Marker> battonMarkers;
  final BitmapDescriptor chargerIcon;
  final BitmapDescriptor battonIcon;
  final String? mapTheme;
  final bool isLoading;

  const MapState({
    this.chargerMarkers = const {},
    this.battonMarkers = const {},
    this.chargerIcon = BitmapDescriptor.defaultMarker,
    this.battonIcon = BitmapDescriptor.defaultMarker,
    this.mapTheme,
    this.isLoading = false,
  });

  MapState copyWith({
    Set<Marker>? chargerMarkers,
    Set<Marker>? battonMarkers,
    BitmapDescriptor? chargerIcon,
    BitmapDescriptor? battonIcon,
    String? mapTheme,
    bool? isLoading,
  }) {
    return MapState(
      chargerMarkers: chargerMarkers ?? this.chargerMarkers,
      battonMarkers: battonMarkers ?? this.battonMarkers,
      chargerIcon: chargerIcon ?? this.chargerIcon,
      battonIcon: battonIcon ?? this.battonIcon,
      mapTheme: mapTheme ?? this.mapTheme,
      isLoading: isLoading ?? this.isLoading,
    );
  }
}
