
class SearchTripModel {
  SearchTripModel({
    required this.id,
    required this.name,
    required this.description,
 //   required this.image,
  //  required this.gallery,
    required this.tripCost,
    required this.discountPercentage,
    required this.governorateId,
    required this.createdAt,
    required this.updatedAt,
    required this.imageUrl,
    required this.galleryUrls,
    required this.favoriteId,
    required this.averageRating,
    required this.finalPrice,
    required this.activities,
  });

  final int? id;
  final String? name;
  final String? description;
 // final String? image;
 // final List<String> gallery;
  final double? tripCost;
  final double? discountPercentage;
  final int? governorateId;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final String? imageUrl;
  final List<String> galleryUrls;
  final dynamic favoriteId;
  final double? averageRating;
  final double? finalPrice;
  final List<dynamic> activities;

  SearchTripModel copyWith({
    int? id,
    String? name,
    String? description,
    String? image,
    List<String>? gallery,
    double? tripCost,
    double? discountPercentage,
    int? governorateId,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? imageUrl,
    List<String>? galleryUrls,
    dynamic? favoriteId,
    double? averageRating,
    double? finalPrice,
    List<dynamic>? activities,
  }) {
    return SearchTripModel(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
     // image: image ?? this.image,
     // gallery: gallery ?? this.gallery,
      tripCost: tripCost ?? this.tripCost,
      discountPercentage: discountPercentage ?? this.discountPercentage,
      governorateId: governorateId ?? this.governorateId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      imageUrl: imageUrl ?? this.imageUrl,
      galleryUrls: galleryUrls ?? this.galleryUrls,
      favoriteId: favoriteId,
      averageRating: averageRating ?? this.averageRating,
      finalPrice: finalPrice ?? this.finalPrice,
      activities: activities ?? this.activities,
    );
  }

  factory SearchTripModel.fromJson(Map<String, dynamic> json){
    return SearchTripModel(
      id: json["id"],
      name: json["name"],
      description: json["description"],
    //  image: json["image"],
     // gallery: json["gallery"] == null ? [] : List<String>.from(json["gallery"]!.map((x) => x)),
      tripCost: json["TripCost"]?.toDouble(),
      discountPercentage: json["discount_percentage"]?.toDouble(),
      governorateId: json["governorate_id"],
      createdAt: DateTime.tryParse(json["created_at"] ?? ""),
      updatedAt: DateTime.tryParse(json["updated_at"] ?? ""),
      imageUrl: json["image_url"],
      galleryUrls: json["gallery_urls"] == null ? [] : List<String>.from(json["gallery_urls"]!.map((x) => x)),
      favoriteId: json["favorite_id"],
      averageRating: json["average_rating"]?.toDouble(),
      finalPrice: json["final_price"]?.toDouble(),
      activities: json["activities"] == null ? [] : List<dynamic>.from(json["activities"]!.map((x) => x)),
    );
  }

}
