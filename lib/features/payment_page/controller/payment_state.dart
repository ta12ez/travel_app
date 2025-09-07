part of 'payment_bloc.dart';

@immutable
sealed class PaymentState extends Equatable {}

final class PaymentInitial extends PaymentState {
  @override
  List<Object> get props => [];
}

class ValidatePaymentLoading extends PaymentState {
  @override
  List<Object> get props => [];
}
class ValidatePaymentSuccess extends PaymentState {
  String message;
  String sessionId;
  ValidatePaymentSuccess({required this.message,required this.sessionId});
  @override
  List<Object> get props => [message,sessionId];
}
class ValidatePaymentError extends PaymentState {
  String sessionId;

  String message;
  ValidatePaymentError({required this.message,required this.sessionId});
  @override
  List<Object> get props => [message,sessionId];
}