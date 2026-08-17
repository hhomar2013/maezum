abstract class AuthState {}
class AuthInitialState extends AuthState{}
class AuthLoadingState extends AuthState{}
class AuthSuccessState extends AuthState{}
class AuthErrorState extends AuthState{
  final String error;
  AuthErrorState(this.error);
}
class LoadingChangePasswordVisibilityState extends AuthState{}
class ChangePasswordVisibilityState extends AuthState{}


class RegisterLoading extends AuthState{}
class RegisterLoaded extends AuthState{}
class RegisterSaved extends AuthState{}
class RegisterError extends AuthState{
  final String error;
  RegisterError(this.error);
}
