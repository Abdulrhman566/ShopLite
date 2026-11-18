import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:session_17_10/features/auth/data/auth_repo.dart';
import 'package:session_17_10/features/auth/presentaion/cubit/auth_state.dart';

class AuthCubit extends Cubit<AuthState> {
  final AuthRepo authRepo;
  AuthCubit(this.authRepo) : super(authinitil());

  login({required String email, required String password}) {
    emit(authloading());
    try {
      authRepo.login(email: email, password: password);
      emit(authsucsess());
    } catch (e) {
      emit(authfailure(e.toString()));
    }
  }

  register({
    required String email,
    required String password,
    required String firstName,
    required String lastName,
    required String phone,
    required String address,
  }) {
    emit(authloading());
    try {
      authRepo.register(
        email: email,
        password: password,
        firstName: firstName,
        lastName: lastName,
        phone: phone,
        address: address,
      );
      emit(authsucsess());
    } catch (e) {
      emit(authfailure(e.toString()));
    }
  }

  logout() async {
    await authRepo.logout();
    emit(authinitil());
  }
}
