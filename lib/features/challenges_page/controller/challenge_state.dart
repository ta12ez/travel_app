part of 'challenge_bloc.dart';

@immutable
sealed class ChallengeState extends Equatable{}

final class ChallengeInitial extends ChallengeState {
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

class ChallengeLoadingState extends ChallengeState {
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

class ChallengeSuccessState extends ChallengeState {
  final List<ChallengeModel> challenges;

  ChallengeSuccessState(this.challenges);

  @override
  // TODO: implement props
  List<Object?> get props => [challenges];
}

class ChallengeErrorState extends ChallengeState {
  final String message;

  ChallengeErrorState(this.message);

  @override
  // TODO: implement props
  List<Object?> get props => [message];
}
