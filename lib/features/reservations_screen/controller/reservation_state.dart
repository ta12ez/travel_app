part of 'reservation_bloc.dart';

sealed class ReservationState extends Equatable {
  const ReservationState();
}

final class ReservationInitial extends ReservationState {
  @override
  List<Object> get props => [];
}

class GetReservationSuccessState extends ReservationState {
  List<ReservationModel>cancelledReservation;
  List<ReservationModel>approvedReservation;
  List<ReservationModel>pendingReservation;

  GetReservationSuccessState(
      {required this.approvedReservation, required this.cancelledReservation, required this.pendingReservation});

  @override
  List<Object> get props =>
      [cancelledReservation, approvedReservation, pendingReservation];
}

class GetReservationLoadingState extends ReservationState {


  @override
  List<Object> get props => [];
}

class GetReservationErrorState extends ReservationState {
  String massege;

  GetReservationErrorState({required this.massege});

  @override
  List<Object> get props => [massege];
}

class CancelReservationLoadingState extends ReservationState {
  @override
  List<Object> get props => [];
}
class CancelReservationSuccessState extends ReservationState {
  @override
  List<Object> get props => [];
}
class CancelReservationErrorState extends ReservationState {
  String massege;
  CancelReservationErrorState({required this.massege});
  @override
  List<Object> get props => [massege];
}

class GetPaidReservationSuccessState extends ReservationState {
 final List<ReservationModel>reservation;

 const GetPaidReservationSuccessState(
      {required this.reservation,});

  @override
  List<Object> get props =>
      [reservation, ];
}

class GetPaidReservationLoadingState extends ReservationState {


  @override
  List<Object> get props => [];
}

class GetPaidReservationErrorState extends ReservationState {
 final String massege;

 const GetPaidReservationErrorState({required this.massege});

  @override
  List<Object> get props => [massege];
}
