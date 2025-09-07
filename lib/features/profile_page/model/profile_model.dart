class UserProfileModel {
  final int? id;
  final String? firstName;
  final String? lastName;
  final String? email;
  final String? phoneNumber;
  final String? address;
  final int? responsibility;
  final String? nationalNumber;
  final String? personalPhoto;

  UserProfileModel({
    required this.id,
    required this.firstName,
    required this.lastName,
    required this.email,
    required this.phoneNumber,
    required this.address,
    required this.responsibility,
    required this.nationalNumber,
    required this.personalPhoto,
  });

  factory UserProfileModel.fromJson(Map<String, dynamic> json) {
    return UserProfileModel(
      id: json['id'],
      firstName: json['FirstName'],
      lastName: json['LastName'],
      email: json['Email'],
      phoneNumber: json['Number'],
      address: json['Address'],
      responsibility: json['responsibility'],
      nationalNumber: json['Nationalnumber'],
      personalPhoto: json['personalPhoto'],
    );
  }
}
