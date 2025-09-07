part of 'favorite_bloc.dart';

sealed class FavoriteState extends Equatable {
  const FavoriteState();
}

final class FavoriteInitial extends FavoriteState {
  @override
  List<Object> get props => [];
}
class FavoriteSuccessState extends FavoriteState{
  FavoriteSuccessState();
  @override
  // TODO: implement props
  List<Object?> get props => [];
}
class FavoriteLoadingState extends FavoriteState{
  @override
  // TODO: implement props
  List<Object?> get props => [];
}
class FavoriteErorrState extends FavoriteState{
  String massege;
  FavoriteErorrState({required this.massege});
  @override
  // TODO: implement props
  List<Object?> get props => [massege];
}
class FavoriteGroupTripSuccessState extends FavoriteState{
  FavoriteGroupTripSuccessState();
  @override
  // TODO: implement props
  List<Object?> get props => [];
}
class FavoriteGroupTripLoadingState extends FavoriteState{
  @override
  // TODO: implement props
  List<Object?> get props => [];
}
class FavoriteGroupTripErorrState extends FavoriteState{
  String massege;
  FavoriteGroupTripErorrState({required this.massege});
  @override
  // TODO: implement props
  List<Object?> get props => [massege];
}
class GetTouristicSiteSuccessState extends FavoriteState{
  @override
  // TODO: implement props
  List<Object?> get props => [];
}
class GetTouristicSiteLoadingState extends FavoriteState{
  @override
  // TODO: implement props
  List<Object?> get props => [];
}
class GetTouristicSiteErorrState extends FavoriteState{
  String massege;
  GetTouristicSiteErorrState({required this.massege});
  @override
  // TODO: implement props
  List<Object?> get props => [massege];
}
class GetGroupTripSuccessState extends FavoriteState{
  @override
  // TODO: implement props
  List<Object?> get props => [];
}
class GetGroupTripLoadingState extends FavoriteState{
  @override
  // TODO: implement props
  List<Object?> get props => [];
}
class GetGroupTripErorrState extends FavoriteState{
  String massege;
  GetGroupTripErorrState({required this.massege});
  @override
  // TODO: implement props
  List<Object?> get props => [massege];
}