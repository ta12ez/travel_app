part of 'contry_detiales_bloc.dart';

@immutable
sealed class ContryDetialesState {}

final class ContryDetialesInitial extends ContryDetialesState {}
class GetContryDetialesSuccessState extends ContryDetialesState{

}
class GetContryDetialesLoadingState extends ContryDetialesState{

}
class GetContryDetialesErrorState extends ContryDetialesState{
String massege;
GetContryDetialesErrorState({required this.massege});
}
class ApplyFilterState extends ContryDetialesState{

  ApplyFilterState();
}
class FavoriteSuccessState extends ContryDetialesState{
  FavoriteSuccessState();
  @override
  // TODO: implement props
  List<Object?> get props => [];
}
class FavoriteLoadingState extends ContryDetialesState{
  @override
  // TODO: implement props
  List<Object?> get props => [];
}
class FavoriteErorrState extends ContryDetialesState{
  String massege;
  FavoriteErorrState({required this.massege});
  @override
  // TODO: implement props
  List<Object?> get props => [massege];
}