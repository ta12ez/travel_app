class FavoriteTouristicSiteModel {
  FavoriteTouristicSiteModel({
    required this.id,
    required this.name,
    required this.description,
  //  required this.image,
    //required this.gallery,
    required this.tripCost,
    required this.discountPercentage,
    required this.governorateId,
    required this.createdAt,
    required this.updatedAt,
    required this.imageUrl,
    required this.galleryUrls,
    required this.finalPrice,
  });

  final int? id;
  final String? name;
  final String? description;
  //final String? image;
 // final List<String> gallery;
  final String? tripCost;
  final String? discountPercentage;
  final int? governorateId;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final String? imageUrl;
  final List<String> galleryUrls;
  final String? finalPrice;

  FavoriteTouristicSiteModel copyWith({
    int? id,
    String? name,
    String? description,
    String? image,
    List<String>? gallery,
    String? tripCost,
    String? discountPercentage,
    int? governorateId,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? imageUrl,
    List<String>? galleryUrls,
    String? finalPrice,
  }) {
    return FavoriteTouristicSiteModel(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
   //   image: image ?? this.image,
    //  gallery: gallery ?? this.gallery,
      tripCost: tripCost ?? this.tripCost,
      discountPercentage: discountPercentage ?? this.discountPercentage,
      governorateId: governorateId ?? this.governorateId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      imageUrl: imageUrl ?? this.imageUrl,
      galleryUrls: galleryUrls ?? this.galleryUrls,
      finalPrice: finalPrice ?? this.finalPrice,
    );
  }

  factory FavoriteTouristicSiteModel.fromJson(Map<String, dynamic> json){
    return FavoriteTouristicSiteModel(
      id: json["id"],
      name: json["name"].toString(),
      description: json["description"].toString(),
     // image: json["image"],
     // gallery: json["gallery"] == null ? [] : List<String>.from(json["gallery"]!.map((x) => x)),
      tripCost: json["TripCost"].toString(),
      discountPercentage: json["discount_percentage"].toString(),
      governorateId: json["governorate_id"],
      createdAt: DateTime.tryParse(json["created_at"] ?? ""),
      updatedAt: DateTime.tryParse(json["updated_at"] ?? ""),
      imageUrl: json["image_url"],
      galleryUrls: json["gallery_urls"] == null ? [] : List<String>.from(json["gallery_urls"]!.map((x) => x)),
      finalPrice: json["final_price"].toString(),
    );
  }

}
