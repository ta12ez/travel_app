part of 'suggestion_bloc.dart';

sealed class SuggestionEvent extends Equatable {
  const SuggestionEvent();
}

class AddSuggestionEvent extends SuggestionEvent {
  final String email;
  final String suggestion;

  AddSuggestionEvent({required this.email, required this.suggestion});

  @override
  List<Object> get props => [email, suggestion];
}