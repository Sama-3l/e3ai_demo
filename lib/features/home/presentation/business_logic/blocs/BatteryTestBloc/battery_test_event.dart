part of 'battery_test_bloc.dart';

@immutable
sealed class BatteryTestEvent {}

class StartCharging extends BatteryTestEvent {}

class StopCharging extends BatteryTestEvent {}

class BatteryTick extends BatteryTestEvent {
  final double percent;
  BatteryTick(this.percent);
}
