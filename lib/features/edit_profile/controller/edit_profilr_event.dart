part of 'edit_profilr_bloc.dart';

@immutable
sealed class EditProfilrEvent extends Equatable {}

class ChangeImageEvent extends EditProfilrEvent {
  @override
  List<Object> get props => [];
}
class ChangeImageProfileEvent extends EditProfilrEvent {
  @override
  List<Object> get props => [];
}
class DeleteImageProfileEvent extends EditProfilrEvent {
  @override
  List<Object> get props => [];
}
class ChangeCitesEvent extends EditProfilrEvent {
  final String city;

  ChangeCitesEvent({required this.city});

  @override
  List<Object?> get props => [city];

}

class EditProfileSubmitEvent extends EditProfilrEvent {
  final String firstName;
  final String lastName;
  final String nationalNumber;
  final String phone;
  final String email;
  final String address;

  EditProfileSubmitEvent( {
    required this.address,
    required this.firstName,
    required this.lastName,
    required this.nationalNumber,
    required this.phone,
    required this.email,
  });

  @override
  List<Object> get props =>
      [firstName, lastName, nationalNumber, phone, email,address];
}