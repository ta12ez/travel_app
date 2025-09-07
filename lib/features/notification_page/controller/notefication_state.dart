part of 'notefication_bloc.dart';

sealed class NoteficationState extends Equatable {
  const NoteficationState();
}

final class NoteficationInitial extends NoteficationState {
  @override
  List<Object> get props => [];
}

class GetNotificationSuccessState extends NoteficationState {
  final List<NotificationModel> notifications;

  GetNotificationSuccessState({required this.notifications});

  @override
  List<Object> get props => [notifications];

}

class GetNotificationLoadingState extends NoteficationState {
  @override
  List<Object> get props => [];
}
class GetNotificationErrorState extends NoteficationState {
  @override
  List<Object> get props => [];
}
class ReadNotificationSuccessState extends NoteficationState {
  final List<NotificationModel> notifications;
  const ReadNotificationSuccessState({required this.notifications});

  @override
  List<Object> get props => [notifications];
}


class ReadNotificationLoadingState extends NoteficationState {
  @override
  List<Object> get props => [];
}
class ReadNotificationErrorState extends NoteficationState {
  @override
  List<Object> get props => [];
}