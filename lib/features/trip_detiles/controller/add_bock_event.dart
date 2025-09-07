part of 'add_bock_bloc.dart';

@immutable
sealed class AddBockEvent extends Equatable{}
class ChangePeopleNumberEvent extends AddBockEvent{
 final int numberOfPeople ;
 ChangePeopleNumberEvent({required this.numberOfPeople});
  @override
  // TODO: implement props
  List<Object?> get props => [numberOfPeople];
}
