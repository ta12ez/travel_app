part of 'forget_password_bloc.dart';

@immutable
sealed class ForgetPasswordState extends Equatable {}

class ForgetPasswordInitial extends ForgetPasswordState {
  @override
  List<Object> get props => [];
}

class CodeSentLoadingState extends ForgetPasswordState {


  @override
  List<Object> get props => [];
}

class CodeSentErrorState extends ForgetPasswordState {
  String massege;

  CodeSentErrorState({required this.massege});

  @override
  List<Object> get props => [massege];
}

class ReCodeSentLoadingState extends ForgetPasswordState {


  @override
  List<Object> get props => [];
}

class ReCodeSentErrorState extends ForgetPasswordState {
  String massege;

  ReCodeSentErrorState({required this.massege});

  @override
  List<Object> get props => [massege];
}

class CodeSentState extends ForgetPasswordState {
  final int timeLeft;

  CodeSentState({required this.timeLeft});

  @override
  List<Object> get props => [timeLeft];
}

class CodeExpiredState extends ForgetPasswordState {


  @override
  List<Object> get props => [];

}

class CodeVerifiedState extends ForgetPasswordState {
  String code;

  CodeVerifiedState({required this.code});

  @override
  List<Object> get props => [code];
}

class CodeLoadingState extends ForgetPasswordState {

  @override
  List<Object> get props => [];
}

class CodeErrorState extends ForgetPasswordState {
  final String message;

  CodeErrorState(this.message);

  @override
  List<Object> get props => [message];
}

class ChangePassWordVisibilityState extends ForgetPasswordState {
  final bool passWordVisibility;

  ChangePassWordVisibilityState({ required this.passWordVisibility});

  @override
  List<Object> get props => [passWordVisibility];
}


class ChangeRePassWordVisibilityState extends ForgetPasswordState {
  final bool rePassWordVisibility;

  ChangeRePassWordVisibilityState({ required this.rePassWordVisibility});

  @override
  List<Object> get props => [rePassWordVisibility];
}

class ResetPasswordLoadingState extends ForgetPasswordState {
  @override
  // TODO: implement props
  List<Object?> get props => [];

}

class ResetPasswordErrorState extends ForgetPasswordState {
  String massege;

  ResetPasswordErrorState({required this.massege});

  @override
  List<Object> get props => [massege];
}

class ResetPasswordSuccessState extends ForgetPasswordState {
  @override
  List<Object> get props => [];
}