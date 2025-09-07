part of 'challenge_bloc.dart';

@immutable
sealed class ChallengeEvent extends Equatable {}

class FetchChallengesEvent extends ChallengeEvent {
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

class ToggleChallengeExpandEvent extends ChallengeEvent {
  final int index;

  ToggleChallengeExpandEvent(this.index);

  @override
  // TODO: implement props
  List<Object?> get props => [index];
}
