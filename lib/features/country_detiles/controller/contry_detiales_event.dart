part of 'contry_detiales_bloc.dart';

@immutable
sealed class ContryDetialesEvent extends Equatable {}

class GetCountryDitailesEvent extends ContryDetialesEvent {
  int id;

  GetCountryDitailesEvent({required this.id});

  @override
  List<Object> get props => [id];
}

class FilterTripsByActivityEvent extends ContryDetialesEvent {
  final int activity;

   FilterTripsByActivityEvent(this.activity);

  @override
  List<Object?> get props => [activity];
}

class FilterTripsByRangePriceEvent extends ContryDetialesEvent {
  final double minPrice, maxPrice;

   FilterTripsByRangePriceEvent(this.minPrice, this.maxPrice);

  @override
  List<Object?> get props => [minPrice, maxPrice];
}

class FilterTripsByRatingEvent extends ContryDetialesEvent {
  final double minRating;

   FilterTripsByRatingEvent(this.minRating);

  @override
  List<Object?> get props => [minRating];
}
class FilterTripsByOffersEvent extends ContryDetialesEvent {
  final bool offers;

  FilterTripsByOffersEvent(this.offers);

  @override
  List<Object?> get props => [offers];
}

class ApplyFilterEvent extends ContryDetialesEvent {

  ApplyFilterEvent();

  @override
  List<Object?> get props => [];
}
class AllFilterEvent extends ContryDetialesEvent {


  @override
  List<Object?> get props => [];
}
class FavoriteSiteEvent extends ContryDetialesEvent {
  int id;

  FavoriteSiteEvent({required this.id});

  @override
  // TODO: implement props
  List<Object?> get props => [id];

}
