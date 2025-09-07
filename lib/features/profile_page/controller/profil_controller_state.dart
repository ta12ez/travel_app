part of 'profil_controller_bloc.dart';

@immutable
sealed class ProfilControllerState extends Equatable{}

final class ProfilControllerInitial extends ProfilControllerState {
  @override
  // TODO: implement props
  List<Object?> get props => [];
}
class GetProfilLoadingState extends ProfilControllerState{
  @override
  // TODO: implement props
  List<Object?> get props => [];

}
class GetProfilSuccessState extends ProfilControllerState{
  UserProfileModel model;
  GetProfilSuccessState({required this.model});
  @override
  // TODO: implement props
  List<Object?> get props => [model];
}
class GetProfilErorrState extends ProfilControllerState{
  final String Erorr;
  GetProfilErorrState(this.Erorr);
  @override
  List<Object?> get props => [Erorr];

}
class GetPointSuccessState extends ProfilControllerState{
  UserPointsModel model;
  GetPointSuccessState({required this.model});
  @override
  // TODO: implement props
  List<Object?> get props => [model];
}
class GetPointErorrState extends ProfilControllerState{
  final String Erorr;
  GetPointErorrState(this.Erorr);
  @override
  List<Object?> get props => [Erorr];

}
class GetPointLoadingState extends ProfilControllerState{
  @override
  // TODO: implement props
  List<Object?> get props => [];

}
class LogoutSuccessState extends ProfilControllerState{
  @override
  // TODO: implement props
  List<Object?> get props => [];
}
class LogoutErorrState extends ProfilControllerState{
  final String Erorr;
  LogoutErorrState(this.Erorr);
  @override
  List<Object?> get props => [Erorr];

}
class LogoutLoadingState extends ProfilControllerState{
  @override
  // TODO: implement props
  List<Object?> get props => [];

}