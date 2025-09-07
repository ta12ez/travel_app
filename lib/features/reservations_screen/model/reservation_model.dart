class ReservationModel {
  ReservationModel({
    required this.id,
    required this.userId,
    required this.groupTripId,
    required this.numberOfPeople,
    required this.tripCost,
    required this.totalCost,
    required this.status,
    required this.isPaid,
    required this.stripePaymentId,
    required this.cancelledAt,
    required this.createdAt,
    required this.updatedAt,
    required this.groupTrip,
  });

  final int? id;
  final int? userId;
  final int? groupTripId;
  final int? numberOfPeople;
  final String? tripCost;
  final String? totalCost;
  final String? status;
  final int? isPaid;
  final dynamic stripePaymentId;
  final dynamic cancelledAt;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final GroupTrip? groupTrip;

  factory ReservationModel.fromJson(Map<String, dynamic> json){
    return ReservationModel(
      id: json["id"],
      userId: json["user_id"],
      groupTripId: json["group_trip_id"],
      numberOfPeople: json["number_of_people"],
      tripCost: json["trip_cost"],
      totalCost: json["total_cost"],
      status: json["status"],
      isPaid: json["is_paid"],
      stripePaymentId: json["stripe_payment_id"],
      cancelledAt: json["cancelled_at"],
      createdAt: DateTime.tryParse(json["created_at"] ?? ""),
      updatedAt: DateTime.tryParse(json["updated_at"] ?? ""),
      groupTrip: json["group_trip"] == null ? null : GroupTrip.fromJson(json["group_trip"]),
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
  //  required this.image,
   // required this.gallery,
    required this.createdAt,
    required this.updatedAt,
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
 // final String? image;
 // final List<String> gallery;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final double? finalPrice;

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
    //  image: json["image"],
     // gallery: json["gallery"] == null ? [] : List<String>.from(json["gallery"]!.map((x) => x)),
      createdAt: DateTime.tryParse(json["created_at"] ?? ""),
      updatedAt: DateTime.tryParse(json["updated_at"] ?? ""),
      finalPrice: json["final_price"].toDouble(),
    );
  }

}
