part of 'notification_bloc.dart';

@immutable
sealed class NotificationEvent {}

class InitNotification extends NotificationEvent {}
class InitNotification1 extends NotificationEvent {}

class TokenUpdated extends NotificationEvent {
  final String token;
  TokenUpdated(this.token);
}
class SendTokenEvent extends NotificationEvent{
  final String token;
  SendTokenEvent({required this.token});
}