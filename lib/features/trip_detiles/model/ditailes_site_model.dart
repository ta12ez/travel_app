// class DitailesSiteModelSiteModel {
//   DitailesSiteModelSiteModel({
//     required this.id,
//     required this.name,
//     required this.description,
//     required this.image,
//     required this.gallery,
//     required this.tripCost,
//     required this.discountPercentage,
//     required this.governorateId,
//     required this.createdAt,
//     required this.updatedAt,
//     required this.imageUrl,
//     required this.averageRating,
//     required this.favoriteId,
//     required this.finalPrice,
//   });
//
//   final int? id;
//   final String? name;
//   final String? description;
//   final String? image;
//   final List<String> gallery;
//   final dynamic? tripCost;
//   final dynamic? discountPercentage;
//   final int? governorateId;
//   final DateTime? createdAt;
//   final DateTime? updatedAt;
//   final String? imageUrl;
//   final dynamic? averageRating;
//   final dynamic favoriteId;
//   final dynamic? finalPrice;
//
//   DitailesSiteModelSiteModel copyWith({
//     int? id,
//     String? name,
//     String? description,
//     String? image,
//     List<String>? gallery,
//     dynamic? tripCost,
//     dynamic? discountPercentage,
//     int? governorateId,
//     DateTime? createdAt,
//     DateTime? updatedAt,
//     String? imageUrl,
//     dynamic? averageRating,
//     dynamic? favoriteId,
//     dynamic? finalPrice,
//   }) {
//     return DitailesSiteModelSiteModel(
//       id: id ?? this.id,
//       name: name ?? this.name,
//       description: description ?? this.description,
//       image: image ?? this.image,
//       gallery: gallery ?? this.gallery,
//       tripCost: tripCost ?? this.tripCost,
//       discountPercentage: discountPercentage ?? this.discountPercentage,
//       governorateId: governorateId ?? this.governorateId,
//       createdAt: createdAt ?? this.createdAt,
//       updatedAt: updatedAt ?? this.updatedAt,
//       imageUrl: imageUrl ?? this.imageUrl,
//       averageRating: averageRating ?? this.averageRating,
//       favoriteId: favoriteId ,
//       finalPrice: finalPrice ?? this.finalPrice,
//     );
//   }
//
//   factory DitailesSiteModelSiteModel.fromJson(Map<String, dynamic> json){
//     return DitailesSiteModelSiteModel(
//       id: json["id"],
//       name: json["name"],
//       description: json["description"],
//       image: json["image"],
//       gallery: json["gallery"] == null ? [] : List<String>.from(json["gallery"]!.map((x) => x)),
//       tripCost: json["TripCost"],
//       discountPercentage: json["discount_percentage"],
//       governorateId: json["governorate_id"],
//       createdAt: DateTime.tryParse(json["created_at"] ?? ""),
//       updatedAt: DateTime.tryParse(json["updated_at"] ?? ""),
//       imageUrl: json["image_url"],
//       averageRating: json["average_rating"],
//       favoriteId: json["favorite_id"],
//       finalPrice: json["final_price"],
//     );
//   }
//
// }
