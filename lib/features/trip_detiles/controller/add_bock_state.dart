part of 'add_bock_bloc.dart';

@immutable
sealed class AddBockState extends Equatable{}

final class AddBockInitial extends AddBockState {
  @override
  // TODO: implement props
  List<Object?> get props => [];
}
class ChangeNumberOfPeopleState extends AddBockState{
  final int numberOfPeople ;
  ChangeNumberOfPeopleState({required this.numberOfPeople});
  @override
  // TODO: implement props
  List<Object?> get props => [numberOfPeople];

}

