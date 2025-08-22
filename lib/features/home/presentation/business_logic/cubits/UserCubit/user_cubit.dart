import 'package:bloc/bloc.dart';

class UserCubit extends Cubit<Map<String, dynamic>> {
  final Map<String, dynamic> currentUser;

  UserCubit(this.currentUser) : super(currentUser);

  changeUser(Map<String, dynamic> currentUser) => emit(currentUser);
}
