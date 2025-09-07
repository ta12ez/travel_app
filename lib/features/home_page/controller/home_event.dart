part of 'home_bloc.dart';

@immutable
sealed class HomeEvent extends Equatable {}

class GetTopRatedEvent extends HomeEvent {
  @override
  // TODO: implement props
  List<Object?> get props => [];

}

class GetHomeGovernDataEvent extends HomeEvent {
  @override
  // TODO: implement props
  List<Object?> get props => [];

}

class GetHomeLatestDataEvent extends HomeEvent {
  @override
  // TODO: implement props
  List<Object?> get props => [];

}

class GetHomeOffersDataEvent extends HomeEvent {
  @override
  // TODO: implement props
  List<Object?> get props => [];

}

class GetHomeGroupTripDataEvent extends HomeEvent {
  @override
  // TODO: implement props
  List<Object?> get props => [];

}

class FavoriteSiteEvent extends HomeEvent {
  int id;

  FavoriteSiteEvent({required this.id});

  @override
  // TODO: implement props
  List<Object?> get props => [id];

}
class FavoriteGroupTripEvent extends HomeEvent {
  int id;

  FavoriteGroupTripEvent({required this.id});

  @override
  // TODO: implement props
  List<Object?> get props => [id];

}
