class GovernorateModel {
  GovernorateModel({
    required this.id,
    required this.name,
    //required this.image,
   // required this.gallery,
    required this.description,
    required this.createdAt,
    required this.updatedAt,
    required this.imageUrl,
    required this.galleryUrls,
  });

  final int? id;
  final String? name;
 // final String? image;
  //final List<String> gallery;
  final String? description;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final String? imageUrl;
  final List<String> galleryUrls;

  GovernorateModel copyWith({
    int? id,
    String? name,
    String? image,
    List<String>? gallery,
    String? description,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? imageUrl,
    List<String>? galleryUrls,
  }) {
    return GovernorateModel(
      id: id ?? this.id,
      name: name ?? this.name,
     // image: image ?? this.image,
     // gallery: gallery ?? this.gallery,
      description: description ?? this.description,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      imageUrl: imageUrl ?? this.imageUrl,
      galleryUrls: galleryUrls ?? this.galleryUrls,
    );
  }

  factory GovernorateModel.fromJson(Map<String, dynamic> json) {
    List<String> parseGallery(dynamic input) {
      if (input is List) {
        return List<String>.from(input);
      } else if (input is Map) {
        return input.values.map((e) => e.toString()).toList();
      } else {
        return [];
      }
    }
    return GovernorateModel(
      id: json['id'] is int ? json['id'] : int.tryParse(json['id'].toString()),
      name: json['name']?.toString(),
    //  image: json['image']?.toString(),
     // gallery: parseGallery(json['gallery']),
      description: json['description']?.toString(),
      createdAt: DateTime.tryParse(json['created_at'] ?? ''),
      updatedAt: DateTime.tryParse(json['updated_at'] ?? ''),
      imageUrl: json['image_url']?.toString(),
      galleryUrls: parseGallery(json['gallery_urls']),    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
    //  'image': image,
     // 'gallery': gallery,
      'description': description,
      'created_at': createdAt?.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
      'image_url': imageUrl,
      'gallery_urls': galleryUrls,
    };
  }
}
