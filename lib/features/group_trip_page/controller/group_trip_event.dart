part of 'group_trip_bloc.dart';

sealed class GroupTripEvent extends Equatable {
  const GroupTripEvent();
}

class GetGroupTripsEvent extends GroupTripEvent {
  @override
  List<Object> get props => [];
}
class FavoriteSiteEvent extends GroupTripEvent {
  int id;

  FavoriteSiteEvent({required this.id});

  @override
  // TODO: implement props
  List<Object?> get props => [id];

}

class FilterTripsByActivityEvent extends GroupTripEvent {
  final int attachments;

  FilterTripsByActivityEvent(this.attachments);

  @override
  List<Object?> get props => [attachments];
}

class FilterTripsByRangePriceEvent extends GroupTripEvent {
  final double minPrice, maxPrice;

  FilterTripsByRangePriceEvent(this.minPrice, this.maxPrice);

  @override
  List<Object?> get props => [minPrice, maxPrice];
}

class FilterTripsByRatingEvent extends GroupTripEvent {
  final double minRating;

  FilterTripsByRatingEvent(this.minRating);

  @override
  List<Object?> get props => [minRating];
}
class FilterTripsByOffersEvent extends GroupTripEvent {
  final bool offers;

  FilterTripsByOffersEvent(this.offers);

  @override
  List<Object?> get props => [offers];
}

class ApplyFilterEvent extends GroupTripEvent {

  ApplyFilterEvent();

  @override
  List<Object?> get props => [];
}
class AllFilterEvent extends GroupTripEvent {


  @override
  List<Object?> get props => [];
}