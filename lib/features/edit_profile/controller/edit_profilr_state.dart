part of 'edit_profilr_bloc.dart';

@immutable
sealed class EditProfilrState extends Equatable {}

final class EditProfilrInitial extends EditProfilrState {
  @override
  List<Object> get props => [];
}
class ChangeCityState extends EditProfilrState {
  final String city;

  ChangeCityState({ required this.city});

  @override
  List<Object> get props => [city];
}
class AddImagesUpdated extends EditProfilrState {
  XFile image;

  AddImagesUpdated({required this.image});

  @override
  List<Object> get props => [image];
}
class EditProfilLoadingState extends EditProfilrState {
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

class EditProfilSuccessState extends EditProfilrState {
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

class EditProfilFailureState extends EditProfilrState {
  final String message;
  EditProfilFailureState({required this.message});

  @override
  List<Object?> get props => [message];
}
class EditProfilImageLoadingState extends EditProfilrState {
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

class EditProfilImageSuccessState extends EditProfilrState {
  @override
  // TODO: implement props
  List<Object?> get props => [];
}

class EditProfilImageFailureState extends EditProfilrState {
  final String message;
  EditProfilImageFailureState({required this.message});

  @override
  List<Object?> get props => [message];
}