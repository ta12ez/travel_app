part of 'profil_controller_bloc.dart';

@immutable
sealed class ProfilControllerEvent extends Equatable {}

class GetProfilEvent extends ProfilControllerEvent {
  @override
  // TODO: implement props
  List<Object?> get props => [];

}

class GetPointEvent extends ProfilControllerEvent {
  @override
  // TODO: implement props
  List<Object?> get props => [];

}

class LogoutEvent extends ProfilControllerEvent {
  @override
  List<Object> get props => [];
}
