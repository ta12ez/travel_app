// // الأحداث
//
// part of 'show_more_trip_bloc.dart';
//
// @immutable
// sealed class ShowMoreTripEvent extends Equatable {
//   const ShowMoreTripEvent();
// }
//
// class FetchGovernorateSitesEvent extends ShowMoreTripEvent {
//   final int governorateId;
//   const FetchGovernorateSitesEvent(this.governorateId);
//
//   @override
//   List<Object?> get props => [governorateId];
// }
//
// class FilterTripsByActivityEvent extends ShowMoreTripEvent {
//   final String activity;
//   const FilterTripsByActivityEvent(this.activity);
//
//   @override
//   List<Object?> get props => [activity];
// }
//
// class FilterTripsByRangePriceEvent extends ShowMoreTripEvent {
//   final double minPrice, maxPrice;
//   const FilterTripsByRangePriceEvent(this.minPrice, this.maxPrice);
//
//   @override
//   List<Object?> get props => [minPrice, maxPrice];
// }
//
// class FilterTripsByRatingEvent extends ShowMoreTripEvent {
//   final double minRating;
//   const FilterTripsByRatingEvent(this.minRating);
//
//   @override
//   List<Object?> get props => [minRating];
// }
