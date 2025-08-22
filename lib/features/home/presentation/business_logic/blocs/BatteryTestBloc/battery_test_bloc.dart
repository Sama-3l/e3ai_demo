import 'dart:async';

import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'battery_test_event.dart';
part 'battery_test_state.dart';

class BatteryTestBloc extends Bloc<BatteryTestEvent, BatteryTestState> {
  StreamSubscription? _sub;

  BatteryTestBloc({required bool startCharging})
    : super(BatteryTestState(percent: 0.22, isCharging: startCharging)) {
    on<StartCharging>(_onStartCharging);
    on<StopCharging>(_onStopCharging);
    on<BatteryTick>((event, emit) {
      emit(state.copyWith(percent: event.percent));
    });

    // 🔹 If app opened and already charging → start immediately
    if (startCharging) {
      add(StartCharging());
    }
  }

  void _onStartCharging(StartCharging event, Emitter<BatteryTestState> emit) {
    _sub?.cancel();

    _sub =
        Stream.periodic(const Duration(milliseconds: 70), (tick) {
          final next = state.percent + 0.01;
          return next > 1.0 ? 1.0 : next;
        }).listen((percent) {
          add(BatteryTick(percent));
          if (percent >= 1.0) {
            add(StopCharging());
          }
        });

    emit(state.copyWith(isCharging: true));
  }

  void _onStopCharging(StopCharging event, Emitter<BatteryTestState> emit) {
    _sub?.cancel();
    emit(state.copyWith(isCharging: true));
  }

  @override
  Future<void> close() {
    _sub?.cancel();
    return super.close();
  }
}
