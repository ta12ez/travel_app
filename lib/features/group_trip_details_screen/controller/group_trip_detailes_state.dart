part of 'group_trip_detailes_bloc.dart';

@immutable
sealed class GroupTripDetailesState extends Equatable {}

final class GroupTripDetailesInitial extends GroupTripDetailesState {
  @override
  List<Object> get props => [];
}

class GetGroupTripsLoadingState extends GroupTripDetailesState {
  @override
  List<Object> get props => [];
}

class GetGroupTripsSuccessState extends GroupTripDetailesState {
  @override
  List<Object> get props => [];
}

class GetGroupTripsErrorState extends GroupTripDetailesState {
  final String masseg;

  GetGroupTripsErrorState({required this.masseg});

  @override
  List<Object> get props => [masseg];
}

class FavoriteSuccessState extends GroupTripDetailesState {
  FavoriteSuccessState();

  @override
  // TODO: implement props
  List<Object?> get props => [];
}

class FavoriteLoadingState extends GroupTripDetailesState {
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

class FavoriteErorrState extends GroupTripDetailesState {
  String massege;

  FavoriteErorrState({required this.massege});

  @override
  // TODO: implement props
  List<Object?> get props => [massege];
}

class SendRatingSuccessState extends GroupTripDetailesState {
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

class SendRatingErrorState extends GroupTripDetailesState {
  final String error;

  SendRatingErrorState({required this.error});

  @override
  // TODO: implement props
  List<Object?> get props => [error];
}

class SendRatingLoadingState extends GroupTripDetailesState {
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

class ChangeChooseAttachmentState extends GroupTripDetailesState {
  int id;
  int count;

  ChangeChooseAttachmentState({required this.id, required this.count});

  @override
  List<Object?> get props => [id, count];
}

class ChangeNumberOfPeopleState extends GroupTripDetailesState {
  final int numberOfPeople;

  ChangeNumberOfPeopleState({required this.numberOfPeople});

  @override
  // TODO: implement props
  List<Object?> get props => [numberOfPeople];

}

class AddReservationLoadingState extends GroupTripDetailesState {
  @override
  List<Object> get props => [];
}

class AddReservationSuccessState extends GroupTripDetailesState {
  @override
  List<Object> get props => [];
}

class AddReservationErrorState extends GroupTripDetailesState {
  final String error;

  AddReservationErrorState({required this.error});

  @override
  List<Object> get props => [error];
}