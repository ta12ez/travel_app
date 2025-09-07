class GroupTripDetailesModel {
  GroupTripDetailesModel({
    required this.id,
    required this.startTime,
    required this.endTime,
    required this.details,
    required this.cost,
    required this.discountPercentage,
    required this.numberOfPeople,
    required this.destinationName,
   // required this.image,
    //required this.gallery,
    required this.createdAt,
    required this.updatedAt,
    required this.imageUrl,
    required this.galleryUrls,
    required this.favoriteId,
    required this.averageRating,
    required this.finalPrice,
    required this.attachments,
    required this.touristSites,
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
 // final List<String> gallery;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final String? imageUrl;
  final List<String> galleryUrls;
  final dynamic favoriteId;
  final double? averageRating;
  final double? finalPrice;
  final List<Attachment> attachments;
  final List<dynamic> touristSites;

  GroupTripDetailesModel copyWith({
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
    double? finalPrice,
    List<Attachment>? attachments,
    List<dynamic>? touristSites,
  }) {
    return GroupTripDetailesModel(
      id: id ?? this.id,
      startTime: startTime ?? this.startTime,
      endTime: endTime ?? this.endTime,
      details: details ?? this.details,
      cost: cost ?? this.cost,
      discountPercentage: discountPercentage ?? this.discountPercentage,
      numberOfPeople: numberOfPeople ?? this.numberOfPeople,
      destinationName: destinationName ?? this.destinationName,
    //  image: image ?? this.image,
      //gallery: gallery ?? this.gallery,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      imageUrl: imageUrl ?? this.imageUrl,
      galleryUrls: galleryUrls ?? this.galleryUrls,
      favoriteId: favoriteId  ,
      averageRating: averageRating ?? this.averageRating,
      finalPrice: finalPrice ?? this.finalPrice,
      attachments: attachments ?? this.attachments,
      touristSites: touristSites ?? this.touristSites,
    );
  }

  factory GroupTripDetailesModel.fromJson(Map<String, dynamic> json){
    return GroupTripDetailesModel(
      id: json["id"],
      startTime: DateTime.tryParse(json["start_time"] ?? ""),
      endTime: DateTime.tryParse(json["end_time"] ?? ""),
      details: json["Details"],
      cost: json["cost"].toDouble(),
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
      finalPrice: json["final_price"].toDouble(),
      attachments: json["attachments"] == null ? [] : List<Attachment>.from(json["attachments"]!.map((x) => Attachment.fromJson(x))),
      touristSites: json["tourist_sites"] == null ? [] : List<dynamic>.from(json["tourist_sites"]!.map((x) => x)),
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
    this.selectedCount = 0, // عدد المرات المختارة
  });

  final int? id;
  final String? name;
  final double? price;
  final int? groupTripId;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  /// عدد المرات التي اختارها المستخدم من هذا المرفق
  final int selectedCount;

  Attachment copyWith({
    int? id,
    String? name,
    double? price,
    int? groupTripId,
    DateTime? createdAt,
    DateTime? updatedAt,
    int? selectedCount,
  }) {
    return Attachment(
      id: id ?? this.id,
      name: name ?? this.name,
      price: price ?? this.price,
      groupTripId: groupTripId ?? this.groupTripId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      selectedCount: selectedCount ?? this.selectedCount,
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
      selectedCount: 0, // عند التحميل من API تكون صفر
    );
  }
}
