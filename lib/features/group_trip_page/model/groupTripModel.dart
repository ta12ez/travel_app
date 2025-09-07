class GroupTripModel {
  GroupTripModel({
    required this.id,
    required this.startTime,
    required this.endTime,
    required this.details,
    required this.cost,
    required this.discountPercentage,
    required this.numberOfPeople,
    required this.destinationName,
  //  required this.image,
   // required this.gallery,
    required this.createdAt,
    required this.updatedAt,
    required this.imageUrl,
    required this.galleryUrls,
    required this.favoriteId,
    required this.averageRating,
    required this.touristSites,
    required this.finalPrice,
    required this.attachments,
  });

  final int? id;
  final DateTime? startTime;
  final DateTime? endTime;
  final String? details;
  final double cost;
  final double? discountPercentage;
  final int? numberOfPeople;
  final String? destinationName;
  //final String? image;
 // final List<String> gallery;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final String? imageUrl;
  final List<String> galleryUrls;
  final dynamic favoriteId;
  final double? averageRating;
  final List<dynamic> touristSites;
  final double finalPrice;
  final List<Attachment> attachments;

  GroupTripModel copyWith({
    int? id,
    DateTime? startTime,
    DateTime? endTime,
    String? details,
    double? cost,
    double? discountPercentage,
    int? numberOfPeople,
    String? destinationName,
    String? image,
    List<String>? gallery,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? imageUrl,
    List<String>? galleryUrls,
    dynamic? favoriteId,
    double? averageRating,
    List<dynamic>? touristSites,
    double? finalPrice,
    List<Attachment>? attachments,
  }) {
    return GroupTripModel(
      id: id ?? this.id,
      startTime: startTime ?? this.startTime,
      endTime: endTime ?? this.endTime,
      details: details ?? this.details,
      cost: cost ?? this.cost,
      discountPercentage: discountPercentage ?? this.discountPercentage,
      numberOfPeople: numberOfPeople ?? this.numberOfPeople,
      destinationName: destinationName ?? this.destinationName,
   //   image: image ?? this.image,
     // gallery: gallery ?? this.gallery,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      imageUrl: imageUrl ?? this.imageUrl,
      galleryUrls: galleryUrls ?? this.galleryUrls,
      favoriteId: favoriteId ,
      averageRating: averageRating ?? this.averageRating,
      touristSites: touristSites ?? this.touristSites,
      finalPrice: finalPrice ?? this.finalPrice,
      attachments: attachments ?? this.attachments,
    );
  }

  factory GroupTripModel.fromJson(Map<String, dynamic> json){
    return GroupTripModel(
      id: json["id"],
      startTime: DateTime.tryParse(json["start_time"] ?? ""),
      endTime: DateTime.tryParse(json["end_time"] ?? ""),
      details: json["Details"],
      cost: json["cost"].toDouble()??0,
      discountPercentage: json["discount_percentage"].toDouble(),
      numberOfPeople: json["number_of_people"],
      destinationName: json["Destination_name"],
    //  image: json["image"],
     // gallery: json["gallery"] == null ? [] : List<String>.from(json["gallery"]!.map((x) => x)),
      createdAt: DateTime.tryParse(json["created_at"] ?? ""),
      updatedAt: DateTime.tryParse(json["updated_at"] ?? ""),
      imageUrl: json["image_url"],
      galleryUrls: json["gallery_urls"] == null ? [] : List<String>.from(json["gallery_urls"]!.map((x) => x)),
      favoriteId: json["favorite_id"],
      averageRating: json["average_rating"].toDouble(),
      touristSites: json["tourist_sites"] == null ? [] : List<dynamic>.from(json["tourist_sites"]!.map((x) => x)),
      finalPrice: json["final_price"].toDouble()??0,
      attachments: json["attachments"] == null ? [] : List<Attachment>.from(json["attachments"]!.map((x) => Attachment.fromJson(x))),
    );
  }

}

class Attachment {
  Attachment({
    required this.id,
    required this.name,
    required this.price,
    required this.groupTripId,
    required this.createdAt,
    required this.updatedAt,
  });

  final int? id;
  final String? name;
  final double? price;
  final int? groupTripId;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  Attachment copyWith({
    int? id,
    String? name,
    double? price,
    int? groupTripId,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Attachment(
      id: id ?? this.id,
      name: name ?? this.name,
      price: price ?? this.price,
      groupTripId: groupTripId ?? this.groupTripId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  factory Attachment.fromJson(Map<String, dynamic> json){
    return Attachment(
      id: json["id"],
      name: json["name"],
      price: json["price"].toDouble(),
      groupTripId: json["group_trip_id"],
      createdAt: DateTime.tryParse(json["created_at"] ?? ""),
      updatedAt: DateTime.tryParse(json["updated_at"] ?? ""),
    );
  }

}



// class GroupTripModel {
//   GroupTripModel({
//     required this.id,
//     required this.startTime,
//     required this.endTime,
//     required this.details,
//     required this.cost,
//     required this.numberOfPeople,
//     required this.destinationName,
//     required this.image,
//     required this.gallery,
//     required this.createdAt,
//     required this.updatedAt,
//     required this.imageUrl,
//     required this.galleryUrls,
//     required this.favoriteId,
//     required this.averageRating,
//     required this.attachments,
//   });
//
//   final int? id;
//   final String? startTime;
//   final String? endTime;
//   final String? details;
//   final double cost;
//   final int? numberOfPeople;
//   final String? destinationName;
//   final String? image;
//   final List<String> gallery;
//   final DateTime? createdAt;
//   final DateTime? updatedAt;
//   final String? imageUrl;
//   final List<String> galleryUrls;
//   final dynamic favoriteId;
//   final double? averageRating;
//   final List<Attachment> attachments;
//
//   GroupTripModel copyWith({
//     int? id,
//     String? startTime,
//     String? endTime,
//     String? details,
//     double? cost,
//     int? numberOfPeople,
//     String? destinationName,
//     String? image,
//     List<String>? gallery,
//     DateTime? createdAt,
//     DateTime? updatedAt,
//     String? imageUrl,
//     List<String>? galleryUrls,
//     dynamic? favoriteId,
//     double? averageRating,
//     List<Attachment>? attachments,
//   }) {
//     return GroupTripModel(
//       id: id ?? this.id,
//       startTime: startTime ?? this.startTime,
//       endTime: endTime ?? this.endTime,
//       details: details ?? this.details,
//       cost: cost ?? this.cost,
//       numberOfPeople: numberOfPeople ?? this.numberOfPeople,
//       destinationName: destinationName ?? this.destinationName,
//       image: image ?? this.image,
//       gallery: gallery ?? this.gallery,
//       createdAt: createdAt ?? this.createdAt,
//       updatedAt: updatedAt ?? this.updatedAt,
//       imageUrl: imageUrl ?? this.imageUrl,
//       galleryUrls: galleryUrls ?? this.galleryUrls,
//       favoriteId: favoriteId ,
//       averageRating: averageRating ?? this.averageRating,
//       attachments: attachments ?? this.attachments,
//     );
//   }
//
//   factory GroupTripModel.fromJson(Map<String, dynamic> json){
//     return GroupTripModel(
//       id: json["id"],
//       startTime: json["start_time"],
//       endTime: json["end_time"],
//       details: json["Details"],
//       cost: json["cost"].toDouble(),
//       numberOfPeople: json["number_of_people"],
//       destinationName: json["Destination_name"],
//       image: json["image"],
//       gallery: json["gallery"] == null ? [] : List<String>.from(json["gallery"]!.map((x) => x)),
//       createdAt: DateTime.tryParse(json["created_at"] ?? ""),
//       updatedAt: DateTime.tryParse(json["updated_at"] ?? ""),
//       imageUrl: json["image_url"],
//       galleryUrls: json["gallery_urls"] == null ? [] : List<String>.from(json["gallery_urls"]!.map((x) => x)),
//       favoriteId: json["favorite_id"],
//       averageRating: json["average_rating"].toDouble(),
//       attachments: json["attachments"] == null ? [] : List<Attachment>.from(json["attachments"]!.map((x) => Attachment.fromJson(x))),
//     );
//   }
//
// }
//
// class Attachment {
//   Attachment({
//     required this.id,
//     required this.name,
//     required this.price,
//     required this.groupTripId,
//     required this.userId,
//     required this.createdAt,
//     required this.updatedAt,
//   });
//
//   final int? id;
//   final String? name;
//   final int? price;
//   final int? groupTripId;
//   final dynamic userId;
//   final DateTime? createdAt;
//   final DateTime? updatedAt;
//
//   Attachment copyWith({
//     int? id,
//     String? name,
//     int? price,
//     int? groupTripId,
//     dynamic? userId,
//     DateTime? createdAt,
//     DateTime? updatedAt,
//   }) {
//     return Attachment(
//       id: id ?? this.id,
//       name: name ?? this.name,
//       price: price ?? this.price,
//       groupTripId: groupTripId ?? this.groupTripId,
//       userId: userId ?? this.userId,
//       createdAt: createdAt ?? this.createdAt,
//       updatedAt: updatedAt ?? this.updatedAt,
//     );
//   }
//
//   factory Attachment.fromJson(Map<String, dynamic> json){
//     return Attachment(
//       id: json["id"],
//       name: json["name"],
//       price: json["price"],
//       groupTripId: json["group_trip_id"],
//       userId: json["user_id"],
//       createdAt: DateTime.tryParse(json["created_at"] ?? ""),
//       updatedAt: DateTime.tryParse(json["updated_at"] ?? ""),
//     );
//   }
//
// }
