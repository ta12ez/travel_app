part of 'trip_detils_bloc.dart';

@immutable
sealed class TripDetilsEvent extends Equatable{}
class ChangeRestourantVisabiltyEvent extends TripDetilsEvent{
  final bool isVisability;
  ChangeRestourantVisabiltyEvent({required this.isVisability});
  @override
  List<Object?> get props => [isVisability];
}
class ChangeHotileVisabiltyEvent extends TripDetilsEvent{
  final bool isVisability;
  ChangeHotileVisabiltyEvent({required this.isVisability});
  @override
  List<Object?> get props => [isVisability];
}
class ChangeActivityVisabiltyEvent extends TripDetilsEvent{
  final bool isVisability;
  ChangeActivityVisabiltyEvent({required this.isVisability});
  @override
  List<Object?> get props => [isVisability];
}
class GetDetailesSiteEvent extends TripDetilsEvent{
  int id;
  GetDetailesSiteEvent({required this.id});
  @override
  List<Object?> get props => [id];
}
class GetHomeOffersDataEvent extends TripDetilsEvent {
  @override
  // TODO: implement props
  List<Object?> get props => [];

}
class SendRatingEvent extends TripDetilsEvent {
  final int siteId;
  final int rating;

  SendRatingEvent({required this.siteId, required this.rating});

  @override
  // TODO: implement props
  List<Object?> get props => [siteId,rating];
}
class FavoriteSiteEvent extends TripDetilsEvent {
  int id;

  FavoriteSiteEvent({required this.id});

  @override
  // TODO: implement props
  List<Object?> get props => [id];

}
