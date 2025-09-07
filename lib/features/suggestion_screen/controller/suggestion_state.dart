part of 'suggestion_bloc.dart';

sealed class SuggestionState extends Equatable {
  const SuggestionState();
}

final class SuggestionInitial extends SuggestionState {
  @override
  List<Object> get props => [];
}

class AddSuggestionSuccessState extends SuggestionState {
  @override
  List<Object> get props => [];
}
class AddSuggestionErrorState extends SuggestionState {
  @override
  List<Object> get props => [];
}
class AddSuggestionLoadingState extends SuggestionState {
  @override
  List<Object> get props => [];
}