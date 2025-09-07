class SiteDetailesModel {
  SiteDetailesModel({
    required this.id,
    required this.name,
    required this.description,
   // required this.image,
   // required this.gallery,
    required this.governorateId,
    required this.createdAt,
    required this.updatedAt,
    required this.imageUrl,
    required this.galleryUrls,
    required this.averageRating,
    required this.hotels,
    required this.restaurants,
    required this.activities,
    required this.groupTrips,
  });

  final int? id;
  final String? name;
  final String? description;
 // final String? image;
  //final List<String> gallery;
  final int? governorateId;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final String? imageUrl;
  final List<String> galleryUrls;
  final double? averageRating;
  final List<Hotel> hotels;
  final List<Hotel> restaurants;
  final List<Activity> activities;
  final List<GroupTrip> groupTrips;

  SiteDetailesModel copyWith({
    int? id,
    String? name,
    String? description,
    String? image,
    List<String>? gallery,
    int? governorateId,
    DateTime? createdAt,
    DateTime? updatedAt,
    String? imageUrl,
    List<String>? galleryUrls,
    double? averageRating,
    List<Hotel>? hotels,
    List<Hotel>? restaurants,
    List<Activity>? activities,
    List<GroupTrip>? groupTrips,
  }) {
    return SiteDetailesModel(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
     // image: image ?? this.image,
     // gallery: gallery ?? this.gallery,
      governorateId: governorateId ?? this.governorateId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      imageUrl: imageUrl ?? this.imageUrl,
      galleryUrls: galleryUrls ?? this.galleryUrls,
      averageRating: averageRating ?? this.averageRating,
      hotels: hotels ?? this.hotels,
      restaurants: restaurants ?? this.restaurants,
      activities: activities ?? this.activities,
      groupTrips: groupTrips ?? this.groupTrips,
    );
  }

  factory SiteDetailesModel.fromJson(Map<String, dynamic> json){
    return SiteDetailesModel(
      id: json["id"],
      name: json["name"],
      description: json["description"],
   //   image: json["image"],
    //  gallery: json["gallery"] == null ? [] : List<String>.from(json["gallery"]!.map((x) => x)),
      governorateId: json["governorate_id"],
      createdAt: DateTime.tryParse(json["created_at"] ?? ""),
      updatedAt: DateTime.tryParse(json["updated_at"] ?? ""),
      imageUrl: json["image_url"],
      galleryUrls: json["gallery_urls"] == null ? [] : List<String>.from(json["gallery_urls"]!.map((x) => x)),
      averageRating: json["average_rating"].toDouble(),
      hotels: json["hotels"] == null ? [] : List<Hotel>.from(json["hotels"]!.map((x) => Hotel.fromJson(x))),
      restaurants: json["restaurants"] == null ? [] : List<Hotel>.from(json["restaurants"]!.map((x) => Hotel.fromJson(x))),
      activities: json["activities"] == null ? [] : List<Activity>.from(json["activities"]!.map((x) => Activity.fromJson(x))),
      groupTrips: json["group_trips"] == null ? [] : List<GroupTrip>.from(json["group_trips"]!.map((x) => GroupTrip.fromJson(x))),
    );
  }

}

class GroupTrip {
  GroupTrip({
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
    required this.averageRating,
    required this.finalPrice,
    required this.pivot,
    required this.attachments,
  });

  final int? id;
  final DateTime? startTime;
  final DateTime? endTime;
  final String? details;
  final double? cost;
  final double? discountPercentage;
  final int? numberOfPeople;
  final String? destinationName;
 // final String? image;
 // final List<String> gallery;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final String? imageUrl;
  final double? averageRating;
  final double? finalPrice;
  final Pivot? pivot;
  final List<Attachment> attachments;

  GroupTrip copyWith({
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
    double? averageRating,
    double? finalPrice,
    Pivot? pivot,
    List<Attachment>? attachments,
  }) {
    return GroupTrip(
      id: id ?? this.id,
      startTime: startTime ?? this.startTime,
      endTime: endTime ?? this.endTime,
      details: details ?? this.details,
      cost: cost ?? this.cost,
      discountPercentage: discountPercentage ?? this.discountPercentage,
      numberOfPeople: numberOfPeople ?? this.numberOfPeople,
      destinationName: destinationName ?? this.destinationName,
   //   image: image ?? this.image,
    //  gallery: gallery ?? this.gallery,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      imageUrl: imageUrl ?? this.imageUrl,
      averageRating: averageRating ?? this.averageRating,
      finalPrice: finalPrice ?? this.finalPrice,
      pivot: pivot ?? this.pivot,
      attachments: attachments ?? this.attachments,
    );
  }

  factory GroupTrip.fromJson(Map<String, dynamic> json){
    return GroupTrip(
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
      averageRating: json["average_rating"].toDouble(),
      finalPrice: json["final_price"].toDouble(),
      pivot: json["pivot"] == null ? null : Pivot.fromJson(json["pivot"]),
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

class Pivot {
  Pivot({
    required this.touristSiteId,
    required this.groupTripId,
  });

  final int? touristSiteId;
  final int? groupTripId;

  Pivot copyWith({
    int? touristSiteId,
    int? groupTripId,
  }) {
    return Pivot(
      touristSiteId: touristSiteId ?? this.touristSiteId,
      groupTripId: groupTripId ?? this.groupTripId,
    );
  }

  factory Pivot.fromJson(Map<String, dynamic> json){
    return Pivot(
      touristSiteId: json["tourist_site_id"],
      groupTripId: json["group_trip_id"],
    );
  }

}

class Activity {
  Activity({
    required this.id,
    required this.name,
    required this.createdAt,
    required this.updatedAt,
    required this.pivot,
  });

  final int? id;
  final String? name;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final PivotActivity? pivot;

  Activity copyWith({
    int? id,
    String? name,
    DateTime? createdAt,
    DateTime? updatedAt,
    PivotActivity? pivot,
  }) {
    return Activity(
      id: id ?? this.id,
      name: name ?? this.name,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      pivot: pivot ?? this.pivot,
    );
  }

  factory Activity.fromJson(Map<String, dynamic> json){
    return Activity(
      id: json["id"],
      name: json["name"],
      createdAt: DateTime.tryParse(json["created_at"] ?? ""),
      updatedAt: DateTime.tryParse(json["updated_at"] ?? ""),
      pivot: json["pivot"] == null ? null : PivotActivity.fromJson(json["pivot"]),
    );
  }

}

class PivotActivity {
  PivotActivity({
    required this.touristSiteId,
    required this.activityId,
  });

  final int? touristSiteId;
  final int? activityId;

  PivotActivity copyWith({
    int? touristSiteId,
    int? activityId,
  }) {
    return PivotActivity(
      touristSiteId: touristSiteId ?? this.touristSiteId,
      activityId: activityId ?? this.activityId,
    );
  }

  factory PivotActivity.fromJson(Map<String, dynamic> json){
    return PivotActivity(
      touristSiteId: json["tourist_site_id"],
      activityId: json["activity_id"],
    );
  }

}

class Hotel {
  Hotel({
    required this.id,
    required this.name,
    required this.status,
    required this.address,
    required this.touristSiteId,
    required this.createdAt,
    required this.updatedAt,
  });

  final int? id;
  final String? name;
  final String? status;
  final String? address;
  final int? touristSiteId;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  Hotel copyWith({
    int? id,
    String? name,
    String? status,
    String? address,
    int? touristSiteId,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Hotel(
      id: id ?? this.id,
      name: name ?? this.name,
      status: status ?? this.status,
      address: address ?? this.address,
      touristSiteId: touristSiteId ?? this.touristSiteId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  factory Hotel.fromJson(Map<String, dynamic> json){
    return Hotel(
      id: json["id"],
      name: json["name"],
      status: json["status"],
      address: json["address"],
      touristSiteId: json["tourist_site_id"],
      createdAt: DateTime.tryParse(json["created_at"] ?? ""),
      updatedAt: DateTime.tryParse(json["updated_at"] ?? ""),
    );
  }

}



// class SiteDetailesModel {
//   SiteDetailesModel({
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
//     required this.galleryUrls,
//     required this.averageRating,
//     required this.finalPrice,
//     required this.hotels,
//     required this.restaurants,
//     required this.activities,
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
//   final List<String> galleryUrls;
//   final dynamic? averageRating;
//   final dynamic? finalPrice;
//   final List<Hotel> hotels;
//   final List<Hotel> restaurants;
//   final List<Activity> activities;
//
//   SiteDetailesModel copyWith({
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
//     List<String>? galleryUrls,
//     dynamic? averageRating,
//     dynamic? finalPrice,
//     List<Hotel>? hotels,
//     List<Hotel>? restaurants,
//     List<Activity>? activities,
//   }) {
//     return SiteDetailesModel(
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
//       galleryUrls: galleryUrls ?? this.galleryUrls,
//       averageRating: averageRating ?? this.averageRating,
//       finalPrice: finalPrice ?? this.finalPrice,
//       hotels: hotels ?? this.hotels,
//       restaurants: restaurants ?? this.restaurants,
//       activities: activities ?? this.activities,
//     );
//   }
//
//   factory SiteDetailesModel.fromJson(Map<String, dynamic> json){
//     return SiteDetailesModel(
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
//       galleryUrls: json["gallery_urls"] == null ? [] : List<String>.from(json["gallery_urls"]!.map((x) => x)),
//       averageRating: json["average_rating"],
//       finalPrice: json["final_price"],
//       hotels: json["hotels"] == null ? [] : List<Hotel>.from(json["hotels"]!.map((x) => Hotel.fromJson(x))),
//       restaurants: json["restaurants"] == null ? [] : List<Hotel>.from(json["restaurants"]!.map((x) => Hotel.fromJson(x))),
//       activities: json["activities"] == null ? [] : List<Activity>.from(json["activities"]!.map((x) => Activity.fromJson(x))),
//     );
//   }
//
// }
//
// class Activity {
//   Activity({
//     required this.id,
//     required this.name,
//     required this.createdAt,
//     required this.updatedAt,
//     required this.pivot,
//   });
//
//   final int? id;
//   final String? name;
//   final DateTime? createdAt;
//   final DateTime? updatedAt;
//   final Pivot? pivot;
//
//   Activity copyWith({
//     int? id,
//     String? name,
//     DateTime? createdAt,
//     DateTime? updatedAt,
//     Pivot? pivot,
//   }) {
//     return Activity(
//       id: id ?? this.id,
//       name: name ?? this.name,
//       createdAt: createdAt ?? this.createdAt,
//       updatedAt: updatedAt ?? this.updatedAt,
//       pivot: pivot ?? this.pivot,
//     );
//   }
//
//   factory Activity.fromJson(Map<String, dynamic> json){
//     return Activity(
//       id: json["id"],
//       name: json["name"],
//       createdAt: DateTime.tryParse(json["created_at"] ?? ""),
//       updatedAt: DateTime.tryParse(json["updated_at"] ?? ""),
//       pivot: json["pivot"] == null ? null : Pivot.fromJson(json["pivot"]),
//     );
//   }
//
// }
//
// class Pivot {
//   Pivot({
//     required this.touristSiteId,
//     required this.activityId,
//   });
//
//   final int? touristSiteId;
//   final int? activityId;
//
//   Pivot copyWith({
//     int? touristSiteId,
//     int? activityId,
//   }) {
//     return Pivot(
//       touristSiteId: touristSiteId ?? this.touristSiteId,
//       activityId: activityId ?? this.activityId,
//     );
//   }
//
//   factory Pivot.fromJson(Map<String, dynamic> json){
//     return Pivot(
//       touristSiteId: json["tourist_site_id"],
//       activityId: json["activity_id"],
//     );
//   }
//
// }
//
// class Hotel {
//   Hotel({
//     required this.id,
//     required this.name,
//     required this.status,
//     required this.address,
//     required this.touristSiteId,
//     required this.createdAt,
//     required this.updatedAt,
//   });
//
//   final int? id;
//   final String? name;
//   final String? status;
//   final String? address;
//   final int? touristSiteId;
//   final DateTime? createdAt;
//   final DateTime? updatedAt;
//
//   Hotel copyWith({
//     int? id,
//     String? name,
//     String? status,
//     String? address,
//     int? touristSiteId,
//     DateTime? createdAt,
//     DateTime? updatedAt,
//   }) {
//     return Hotel(
//       id: id ?? this.id,
//       name: name ?? this.name,
//       status: status ?? this.status,
//       address: address ?? this.address,
//       touristSiteId: touristSiteId ?? this.touristSiteId,
//       createdAt: createdAt ?? this.createdAt,
//       updatedAt: updatedAt ?? this.updatedAt,
//     );
//   }
//
//   factory Hotel.fromJson(Map<String, dynamic> json){
//     return Hotel(
//       id: json["id"],
//       name: json["name"],
//       status: json["status"],
//       address: json["address"],
//       touristSiteId: json["tourist_site_id"],
//       createdAt: DateTime.tryParse(json["created_at"] ?? ""),
//       updatedAt: DateTime.tryParse(json["updated_at"] ?? ""),
//     );
//   }
//
// }
