part of 'toggle_charge_type_cubit.dart';

@immutable
sealed class ToggleChargeTypeState {
  final bool showBatton;
  final bool showCharger;

  ToggleChargeTypeState({required this.showBatton, required this.showCharger});
}

final class ToggleChargeTypeInitial extends ToggleChargeTypeState {
  ToggleChargeTypeInitial({
    required super.showBatton,
    required super.showCharger,
  });
}

final class ToggleChargeState extends ToggleChargeTypeState {
  ToggleChargeState({required super.showBatton, required super.showCharger});
}
