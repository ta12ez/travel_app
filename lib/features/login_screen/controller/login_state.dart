part of 'login_bloc.dart';

@immutable
sealed class LoginState extends Equatable {}

final class LoginInitial extends LoginState {
  @override
  List<Object> get props => [];
}

class ChangePassWordVisibilityState extends LoginState {
  final bool passWordVisibility;

  ChangePassWordVisibilityState({ required this.passWordVisibility});

  @override
  List<Object> get props => [passWordVisibility];
}
class LoginLoadState extends LoginState {
  @override
  List<Object> get props => [];
}
class LoginSuccessState extends LoginState {
  @override
  // TODO: implement props
  List<Object?> get props => [];

}
class LoginErorrState extends LoginState {
  final String Erorr;
  LoginErorrState({required this.Erorr});
  @override
  List<Object?> get props => [Erorr];

}