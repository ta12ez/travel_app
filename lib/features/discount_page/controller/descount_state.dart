part of 'descount_bloc.dart';

sealed class DescountState extends Equatable {
  const DescountState();
}

final class DescountInitial extends DescountState {
  @override
  List<Object> get props => [];
}

class GetReservationSuccessState extends DescountState {
  final PaymentReservationModel paymentReservationModel;

  const GetReservationSuccessState({required this.paymentReservationModel});

  @override
  List<Object> get props => [paymentReservationModel];
}


class GetReservationLoadingState extends DescountState {

  @override
  List<Object> get props => [];
}

class GetReservationErrorState extends DescountState {
  final String error;

  const GetReservationErrorState({required this.error});

  @override
  List<Object> get props => [error];
}

class ApplyDiscountCodeSuccessState extends DescountState {
  final DiscountCodeModel discountCodeModel;

  const ApplyDiscountCodeSuccessState({required this.discountCodeModel});

  @override
  List<Object> get props => [discountCodeModel];
}


class ApplyDiscountCodeLoadingState extends DescountState {

  @override
  List<Object> get props => [];
}

class ApplyDiscountCodeErrorState extends DescountState {
  final String error;

  const ApplyDiscountCodeErrorState({required this.error});

  @override
  List<Object> get props => [error];
}

class ApplyDiscountPointSuccessState extends DescountState {
  final DiscountPointModel discountPointModel;

  const ApplyDiscountPointSuccessState({required this.discountPointModel});

  @override
  List<Object> get props => [discountPointModel];
}


class ApplyDiscountPointLoadingState extends DescountState {

  @override
  List<Object> get props => [];
}

class ApplyDiscountPointErrorState extends DescountState {
  final String error;

  const ApplyDiscountPointErrorState({required this.error});

  @override
  List<Object> get props => [error];
}


class CreatePaySessionSuccessState extends DescountState {
  final String url;

  const CreatePaySessionSuccessState({required this.url});

  @override
  List<Object> get props => [url];
}


class CreatePaySessionLoadingState extends DescountState {

  @override
  List<Object> get props => [];
}

class CreatePaySessionErrorState extends DescountState {
  final String error;

  const CreatePaySessionErrorState({required this.error});

  @override
  List<Object> get props => [error];
}

class ChangeDiscuntModeState extends DescountState {
  final String mode;

 const ChangeDiscuntModeState({required this.mode});

  @override
  List<Object> get props => [mode];

}

class GetPointSuccessState extends DescountState {
  final int point;

  const GetPointSuccessState({required this.point});

  @override
  List<Object> get props => [point];
}


class GetPointLoadingState extends DescountState {

  @override
  List<Object> get props => [];
}

class GetPointErrorState extends DescountState {
  final String error;

  const GetPointErrorState({required this.error});

  @override
  List<Object> get props => [error];
}