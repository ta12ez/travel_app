part of 'forget_password_bloc.dart';

@immutable
sealed class ForgetPasswordEvent extends Equatable {}

class ReEnterEmailEvent extends ForgetPasswordEvent {
  @override
  // TODO: implement props
  List<Object?> get props => [];

}

class SendCodeEvent extends ForgetPasswordEvent {
  final String email;

  SendCodeEvent(this.email);

  @override
  List<Object> get props => [email];
}

class ResetPasswordEvent extends ForgetPasswordEvent {
  String code;
  String passWord;

  ResetPasswordEvent({required this.code, required this.passWord});

  @override
  List<Object> get props => [code,passWord];

}

class ResendCodeEvent extends ForgetPasswordEvent {
  @override
  List<Object> get props => [];
}

class TickEvent extends ForgetPasswordEvent {
  @override
  List<Object> get props => [];
}

class VerifyCodeEvent extends ForgetPasswordEvent {
  final String code;

  VerifyCodeEvent(this.code);

  @override
  List<Object> get props => [code];
}

class ChangePasswordVisibilityEvent extends ForgetPasswordEvent {
  final bool passwordVisibility;

  ChangePasswordVisibilityEvent({required this.passwordVisibility});

  @override
  List<Object?> get props => [passwordVisibility];

}

class ChangeRePasswordVisibilityEvent extends ForgetPasswordEvent {
  final bool rePasswordVisibility;

  ChangeRePasswordVisibilityEvent({required this.rePasswordVisibility});

  @override
  List<Object?> get props => [rePasswordVisibility];

}
