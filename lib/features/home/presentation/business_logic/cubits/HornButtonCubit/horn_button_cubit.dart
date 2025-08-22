import 'dart:async';
import 'package:flutter_bloc/flutter_bloc.dart';
part 'horn_button_state.dart';

class HornButtonCubit extends Cubit<HornButtonState> {
  HornButtonCubit() : super(HornButtonState(isOn: false, secondsLeft: 0));

  Timer? _timer;

  void press() {
    if (!state.isOn) {
      // turn ON and start countdown
      emit(HornButtonState(isOn: true, secondsLeft: 5));
      _timer?.cancel();
      _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
        if (state.secondsLeft <= 1) {
          emit(HornButtonState(isOn: false, secondsLeft: 0));
          timer.cancel();
        } else {
          emit(state.copyWith(secondsLeft: state.secondsLeft - 1));
        }
      });
    } else {
      // pressed again → cancel and turn OFF
      _timer?.cancel();
      emit(HornButtonState(isOn: false, secondsLeft: 0));
    }
  }

  @override
  Future<void> close() {
    _timer?.cancel();
    return super.close();
  }
}
