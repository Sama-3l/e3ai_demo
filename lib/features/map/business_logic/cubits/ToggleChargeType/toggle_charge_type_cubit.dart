import 'package:bloc/bloc.dart';
import 'package:meta/meta.dart';

part 'toggle_charge_type_state.dart';

class ToggleChargeTypeCubit extends Cubit<ToggleChargeTypeState> {
  ToggleChargeTypeCubit()
    : super(ToggleChargeTypeInitial(showBatton: true, showCharger: true));

  toggle(bool showBatton, bool showCharger) =>
      emit(ToggleChargeState(showBatton: showBatton, showCharger: showCharger));
}
