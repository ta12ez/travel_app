part of 'register_bloc.dart';

@immutable
sealed class RegisterState extends Equatable {}

final class RegisterInitial extends RegisterState {
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

class ChangeSafetyState extends RegisterState {
  final bool safety;

  ChangeSafetyState({ required this.safety});

  @override
  List<Object> get props => [safety];
}

class ChangePassWordVisibilityState extends RegisterState {
  final bool passWordVisibility;

  ChangePassWordVisibilityState({ required this.passWordVisibility});

  @override
  List<Object> get props => [passWordVisibility];
}
class ChangeCityState extends RegisterState {
  final String city;

  ChangeCityState({ required this.city});

  @override
  List<Object> get props => [city];
}

class ChangeRePassWordVisibilityState extends RegisterState {
  final bool rePassWordVisibility;

  ChangeRePassWordVisibilityState({ required this.rePassWordVisibility});

  @override
  List<Object> get props => [rePassWordVisibility];
}

class AddImagesUpdated extends RegisterState {
  XFile image;

  AddImagesUpdated({required this.image});

  @override
  List<Object> get props => [image];
}
class RegisterLoadingState extends RegisterState {
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

class RegisterSuccessState extends RegisterState {
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

class RegisterFailureState extends RegisterState {
  final String message;
  RegisterFailureState({required this.message});

  @override
  List<Object?> get props => [message];
}