part of 'reservation_bloc.dart';

sealed class ReservationEvent extends Equatable {
  const ReservationEvent();
}

class GetReservationEvent extends ReservationEvent {
  @override
  List<Object> get props => [];
}

class CancelReservationEvent extends ReservationEvent {
  int id;

  CancelReservationEvent({required this.id});

  @override
  List<Object> get props => [id];
}
class GetPaidReservationEvent extends ReservationEvent {
  @override
  List<Object> get props => [];
}
