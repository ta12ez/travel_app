class FavoriteGroupTripModel {
  FavoriteGroupTripModel({
    required this.id,
    required this.startTime,
    required this.endTime,
    required this.details,
    required this.cost,
    required this.discountPercentage,
    required this.numberOfPeople,
    required this.destinationName,
   // required this.image,
   // required this.gallery,
    required this.createdAt,
    required this.updatedAt,
    required this.imageUrl,
    required this.galleryUrls,
    required this.finalPrice,
  });

  final int? id;
  final DateTime? startTime;
  final DateTime? endTime;
  final String? details;
  final double? cost;
  final double? discountPercentage;
  final int? numberOfPeople;
  final String? destinationName;
  //final String? image;
  //final List<String> gallery;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final String? imageUrl;
  final List<String> galleryUrls;
  final double? finalPrice;

  FavoriteGroupTripModel copyWith({
    int? id,
    DateTime? startTime,
    DateTime? endTime,
    String? details,
    double? cost,
    double? discountPercentage,
    int? numberOfPeople,
   // String? destinationName,
   // String? image,
    List<String>? gallery,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? imageUrl,
    List<String>? galleryUrls,
    double? finalPrice,
  }) {
    return FavoriteGroupTripModel(
      id: id ?? this.id,
      startTime: startTime ?? this.startTime,
      endTime: endTime ?? this.endTime,
      details: details ?? this.details,
      cost: cost ?? this.cost,
      discountPercentage: discountPercentage ?? this.discountPercentage,
      numberOfPeople: numberOfPeople ?? this.numberOfPeople,
      destinationName: destinationName ?? this.destinationName,
     // image: image ?? this.image,
     // gallery: gallery ?? this.gallery,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      imageUrl: imageUrl ?? this.imageUrl,
      galleryUrls: galleryUrls ?? this.galleryUrls,
      finalPrice: finalPrice ?? this.finalPrice,
    );
  }

  factory FavoriteGroupTripModel.fromJson(Map<String, dynamic> json){
    return FavoriteGroupTripModel(
      id: json["id"],
      startTime: DateTime.tryParse(json["start_time"] ?? ""),
      endTime: DateTime.tryParse(json["end_time"] ?? ""),
      details: json["Details"],
      cost: json["cost"].toDouble(),
      discountPercentage: json["discount_percentage"].toDouble(),
      numberOfPeople: json["number_of_people"],
      destinationName: json["Destination_name"],
     // image: json["image"],
     // gallery: json["gallery"] == null ? [] : List<String>.from(json["gallery"]!.map((x) => x)),
      createdAt: DateTime.tryParse(json["created_at"] ?? ""),
      updatedAt: DateTime.tryParse(json["updated_at"] ?? ""),
      imageUrl: json["image_url"],
      galleryUrls: json["gallery_urls"] == null ? [] : List<String>.from(json["gallery_urls"]!.map((x) => x)),
      finalPrice: json["final_price"].toDouble(),
    );
  }

}
