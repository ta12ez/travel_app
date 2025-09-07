part of 'payment_bloc.dart';

@immutable
sealed class PaymentEvent extends Equatable {}

class ValidatePaymentEvent extends PaymentEvent {
  String sessionId;

  ValidatePaymentEvent({required this.sessionId});

  @override
  List<Object> get props => [sessionId];
}