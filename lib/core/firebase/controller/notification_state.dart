part of 'notification_bloc.dart';

@immutable
sealed class NotificationState {}

final class NotificationInitial extends NotificationState {}

class NotificationStateSuccess extends NotificationState {
  final String? fcmToken;
  NotificationStateSuccess({this.fcmToken});
}