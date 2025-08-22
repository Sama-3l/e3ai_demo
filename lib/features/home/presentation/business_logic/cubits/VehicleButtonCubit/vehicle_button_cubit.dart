import 'package:flutter_bloc/flutter_bloc.dart';

class VehicleButtonCubit extends Cubit<bool> {
  VehicleButtonCubit() : super(false); // starts OFF

  void toggle() => emit(!state);

  void turnOn() => emit(true);

  void turnOff() => emit(false);
}
