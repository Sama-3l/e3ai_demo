part of 'horn_button_cubit.dart';

class HornButtonState {
  final bool isOn;
  final int secondsLeft;

  HornButtonState({required this.isOn, required this.secondsLeft});

  HornButtonState copyWith({bool? isOn, int? secondsLeft}) {
    return HornButtonState(
      isOn: isOn ?? this.isOn,
      secondsLeft: secondsLeft ?? this.secondsLeft,
    );
  }
}
