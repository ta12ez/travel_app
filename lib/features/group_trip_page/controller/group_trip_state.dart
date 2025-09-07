part of 'group_trip_bloc.dart';

sealed class GroupTripState extends Equatable {
  const GroupTripState();
}

final class GroupTripInitial extends GroupTripState {
  @override
  List<Object> get props => [];
}

class GetGroupTripsLoadingState extends GroupTripState {
  @override
  List<Object> get props => [];
}

class GetGroupTripsSuccessState extends GroupTripState {
  @override
  List<Object> get props => [];
}

class GetGroupTripsErrorState extends GroupTripState {
  final String masseg;
  GetGroupTripsErrorState({required this.masseg});
  @override
  List<Object> get props => [masseg];
}
class FavoriteSuccessState extends GroupTripState{
  FavoriteSuccessState();
  @override
  // TODO: implement props
  List<Object?> get props => [];
}
class FavoriteLoadingState extends GroupTripState{
  @override
  // TODO: implement props
  List<Object?> get props => [];
}
class FavoriteErorrState extends GroupTripState{
  String massege;
  FavoriteErorrState({required this.massege});
  @override
  // TODO: implement props
  List<Object?> get props => [massege];
}
class ApplyFilterState extends GroupTripState{
 List<GroupTripModel>groupTrips;
 double? minRating;
 int? attachmentsFilter;
 double? minPrice;
 double? maxPrice;
 bool?offers;
  ApplyFilterState({required this.groupTrips,required this.minRating,required this.attachmentsFilter,required this.maxPrice,required this.minPrice,required this.offers});
  @override
  // TODO: implement props
  List<Object?> get props => [groupTrips,minRating,attachmentsFilter,maxPrice,minPrice,offers];
}