part of 'descount_bloc.dart';

sealed class DescountEvent extends Equatable {
  const DescountEvent();

}

class GetUserPointEvent extends DescountEvent {
  @override
  List<Object> get props => [];
}

class GetReservationEvent extends DescountEvent {
  final int id;

  const GetReservationEvent({required this.id});

  @override
  List<Object> get props => [id];
}

class ApplyDiscountCodeEvent extends DescountEvent {
  final int id;

  const ApplyDiscountCodeEvent({required this.id});

  @override
  List<Object> get props => [id];
}


class ApplyDiscountPointEvent extends DescountEvent {
  final int id;
  final String price;
  final String point;

  const ApplyDiscountPointEvent(
      {required this.price, required this.id, required this.point});

  @override
  List<Object> get props => [price, id, point];
}

class CreatePaySessionEvent extends DescountEvent {
  final int id;

  const CreatePaySessionEvent({required this.id});

  @override
  List<Object> get props => [id];
}

class ChangeDiscuntModeEvent extends DescountEvent {
  final String discuntMode;

  const ChangeDiscuntModeEvent({required this.discuntMode});

  @override
  List<Object> get props => [discuntMode];
}