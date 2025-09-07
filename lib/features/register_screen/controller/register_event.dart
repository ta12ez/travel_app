part of 'register_bloc.dart';

@immutable
sealed class RegisterEvent extends Equatable{}

class ChangeSafetyEvent extends RegisterEvent{
  final bool safety;
  ChangeSafetyEvent({required this.safety});
  @override
  List<Object?> get props => [safety];

}

class ChangePasswordVisibilityEvent extends RegisterEvent{
  final bool passwordVisibility;
  ChangePasswordVisibilityEvent({required this.passwordVisibility});
  @override
  List<Object?> get props => [passwordVisibility];

}
class ChangeCitesEvent extends RegisterEvent{
  final String city;
  ChangeCitesEvent({required this.city});
  @override
  List<Object?> get props => [city];

}
class ChangeRePasswordVisibilityEvent extends RegisterEvent{
  final bool rePasswordVisibility;
  ChangeRePasswordVisibilityEvent({required this.rePasswordVisibility});
  @override
  List<Object?> get props => [rePasswordVisibility];

}

class ChangeImageEvent extends RegisterEvent{
  @override
  List<Object?> get props => [];

}
class PickFrontIdImageEvent extends RegisterEvent {
  @override
  List<Object?> get props => [];
}
class PickBackIdImageEvent extends RegisterEvent {
  @override
  List<Object?> get props => [];
}

class SubmitRegisterEvent extends RegisterEvent {
  final String firstName;
  final String lastName;
  final String nationalNumber;
  final String phone;
  final String email;
  final String password;

  SubmitRegisterEvent({
    required this.firstName,
    required this.lastName,
    required this.nationalNumber,
    required this.phone,
    required this.email,
    required this.password,

  });

  @override
  List<Object?> get props => [
    firstName,
    lastName,
    nationalNumber,
    phone,
    email,
    password,

  ];
}