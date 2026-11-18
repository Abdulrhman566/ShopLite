abstract class AuthState {}

class authinitil extends AuthState {}

class authloading extends AuthState {}

class authsucsess extends AuthState {}

class authfailure extends AuthState {
  final String message;
  authfailure(this.message);
}
