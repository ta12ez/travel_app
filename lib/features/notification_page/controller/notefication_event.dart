part of 'notefication_bloc.dart';

sealed class NoteficationEvent extends Equatable {
  const NoteficationEvent();
}

class GetNotificationEvent extends NoteficationEvent {
  @override
  List<Object> get props => [];
}

class ReadNotificationEvent extends NoteficationEvent {
  @override
  List<Object> get props => [];
}