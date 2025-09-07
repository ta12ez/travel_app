part of 'favorite_bloc.dart';

sealed class FavoriteEvent extends Equatable {
  const FavoriteEvent();
}

class FavoriteSiteEvent extends FavoriteEvent {
  int id;

  FavoriteSiteEvent({required this.id});

  @override
  // TODO: implement props
  List<Object?> get props => [id];

}
class FavoriteGroupTripEvent extends FavoriteEvent {
  int id;

  FavoriteGroupTripEvent({required this.id});

  @override
  // TODO: implement props
  List<Object?> get props => [id];

}

class GetTouristicSiteEvent extends FavoriteEvent {
  @override
  List<Object> get props => [];
}
class GetGroupTripEvent extends FavoriteEvent {
  @override
  List<Object> get props => [];
}