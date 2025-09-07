part of 'search_bloc.dart';

@immutable
sealed class SearchState extends Equatable {}

final class SearchInitial extends SearchState {
  @override
  List<Object> get props => [];
}

class SearchSuccessState extends SearchState {
  @override
  List<Object> get props => [];
}

class SearchLoadingState extends SearchState {
  @override
  List<Object> get props => [];
}

class SearchErorrState extends SearchState {
   final String error;

  SearchErorrState({required this.error});
    @override
    List<Object> get props => [error];

}

class FavoriteSuccessState extends SearchState {
  FavoriteSuccessState();

  @override
  // TODO: implement props
  List<Object?> get props => [];
}

class FavoriteLoadingState extends SearchState {
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

class FavoriteErorrState extends SearchState {
  String massege;

  FavoriteErorrState({required this.massege});

  @override
  // TODO: implement props
  List<Object?> get props => [massege];
}
