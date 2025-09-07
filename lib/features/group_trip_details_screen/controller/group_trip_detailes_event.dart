part of 'group_trip_detailes_bloc.dart';

@immutable
sealed class GroupTripDetailesEvent extends Equatable {}

class GetGroupTripEvent extends GroupTripDetailesEvent {
  int id;

  GetGroupTripEvent({required this.id});

  @override
  List<Object> get props => [id];
}

class FavoriteSiteEvent extends GroupTripDetailesEvent {
  int id;

  FavoriteSiteEvent({required this.id});

  @override
  // TODO: implement props
  List<Object?> get props => [id];

}

class SendRatingEvent extends GroupTripDetailesEvent {
  final int siteId;
  final int rating;

  SendRatingEvent({required this.siteId, required this.rating});

  @override
  // TODO: implement props
  List<Object?> get props => [siteId, rating];
}

class IncreaseAttachmentEvent extends GroupTripDetailesEvent {
  final int id;

  IncreaseAttachmentEvent({required this.id});

  @override
  List<Object> get props => [id];
}

class DecreaseAttachmentEvent extends GroupTripDetailesEvent {
  final int id;

  DecreaseAttachmentEvent({required this.id});

  @override
  List<Object> get props => [id];
}

class ChangePeopleNumberEvent extends GroupTripDetailesEvent {
  final int numberOfPeople;

  ChangePeopleNumberEvent({required this.numberOfPeople});

  @override
  // TODO: implement props
  List<Object?> get props => [numberOfPeople];
}

class AddReservationEvent extends GroupTripDetailesEvent {
  final int id;
  final int numberOfPeople;
  final double totalCost;
  final List<Map<String, dynamic>>attachment;

  AddReservationEvent(
      {required this.id, required this.totalCost, required this.numberOfPeople, required this.attachment});

  @override
  List<Object> get props => [id, numberOfPeople, totalCost, attachment];

}

class CalculatePriceEvent extends GroupTripDetailesEvent {

  @override
  List<Object> get props => [];
}