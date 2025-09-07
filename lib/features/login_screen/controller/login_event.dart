part of 'login_bloc.dart';

@immutable
sealed class LoginEvent extends Equatable{}
class ChangePasswordVisibilityEvent extends LoginEvent{
  final bool passwordVisibility;
  ChangePasswordVisibilityEvent({required this.passwordVisibility});
  @override
  List<Object?> get props => [passwordVisibility];

}
class LoginToEvent extends LoginEvent{
  final String email;
  final String password;
  LoginToEvent({required this.email,required this.password});
  @override
  List<Object?> get props => [email,password];
}