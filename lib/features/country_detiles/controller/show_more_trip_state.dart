//
// // الحالات
//
// part of 'show_more_trip_bloc.dart';
//
// @immutable
// sealed class ShowMoreTripState extends Equatable {
//   const ShowMoreTripState();
// }
//
// class TripInitial extends ShowMoreTripState {
//   @override
//   List<Object?> get props => [];
// }
//
// class TripLoading extends ShowMoreTripState {
//   @override
//   List<Object?> get props => [];
// }
//
// class TripLoaded extends ShowMoreTripState {
//   final List<SiteModel> sites;
//   final String? activityFilter;
//   final double? minPrice, maxPrice;
//   final double? minRating;
//   final GovernorateModel governorate;
//
//   const TripLoaded({
//     required this.sites,
//     this.activityFilter,
//     this.minPrice,
//     this.maxPrice,
//     this.minRating,
//     required this.governorate,
//   });
//
//   @override
//   List<Object?> get props => [
//     sites,
//     activityFilter ?? '',
//     minPrice ?? -1,
//     maxPrice ?? -1,
//     minRating ?? -1,
//     governorate
//   ];
// }
//
// class TripError extends ShowMoreTripState {
//   final String message;
//   const TripError(this.message);
//   @override
//   List<Object?> get props => [message];
// }
