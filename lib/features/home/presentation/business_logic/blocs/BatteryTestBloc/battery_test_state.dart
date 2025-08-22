part of 'battery_test_bloc.dart';

class BatteryTestState {
  final double percent;
  final bool isCharging;

  BatteryTestState({required this.percent, required this.isCharging});

  BatteryTestState copyWith({double? percent, bool? isCharging}) {
    return BatteryTestState(
      percent: percent ?? this.percent,
      isCharging: isCharging ?? this.isCharging,
    );
  }
}
