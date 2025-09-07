part of 'search_bloc.dart';

@immutable
sealed class SearchEvent {}
class GetGroupSearchTripEvent extends SearchEvent{
  String text;
  GetGroupSearchTripEvent({required this.text});
}
class GetTripSearchEvent extends SearchEvent{
  String text;
  GetTripSearchEvent({required this.text});
}

class FavoriteSiteEvent extends SearchEvent {
  int id;

  FavoriteSiteEvent({required this.id});

  @override
  // TODO: implement props
  List<Object?> get props => [id];

}
class FavoriteGroupTripEvent extends SearchEvent {
  int id;

  FavoriteGroupTripEvent({required this.id});

  @override
  // TODO: implement props
  List<Object?> get props => [id];

}