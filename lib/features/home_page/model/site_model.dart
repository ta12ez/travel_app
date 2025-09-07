class SiteModel {
  SiteModel({
    required this.id,
    required this.name,
    required this.description,
  //  required this.image,
   // required this.gallery,
    required this.governorateId,
    required this.createdAt,
    required this.updatedAt,
    required this.imageUrl,
    required this.averageRating,
    required this.favoriteId,
  });

  final int? id;
  final String? name;
  final String? description;
//  final String? image;
 // final List<String> gallery;
  final int? governorateId;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final String? imageUrl;
  final double? averageRating;
  final dynamic favoriteId;

  SiteModel copyWith({
    int? id,
    String? name,
    String? description,
    String? image,
    List<String>? gallery,
    int? governorateId,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? imageUrl,
    double? averageRating,
    dynamic? favoriteId,
  }) {
    return SiteModel(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
   //   image: image ?? this.image,
    //  gallery: gallery ?? this.gallery,
      governorateId: governorateId ?? this.governorateId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      imageUrl: imageUrl ?? this.imageUrl,
      averageRating: averageRating ?? this.averageRating,
      favoriteId: favoriteId ,
    );
  }

  factory SiteModel.fromJson(Map<String, dynamic> json){
    return SiteModel(
      id: json["id"],
      name: json["name"],
      description: json["description"],
   //   image: json["image"],
    //  gallery: json["gallery"] == null ? [] : List<String>.from(json["gallery"]!.map((x) => x)),
      governorateId: json["governorate_id"],
      createdAt: DateTime.tryParse(json["created_at"] ?? ""),
      updatedAt: DateTime.tryParse(json["updated_at"] ?? ""),
      imageUrl: json["image_url"],
      averageRating: json["average_rating"].toDouble(),
      favoriteId: json["favorite_id"],
    );
  }

}
