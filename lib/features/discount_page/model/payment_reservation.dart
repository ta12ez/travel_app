class PaymentReservationModel {
  PaymentReservationModel({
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
    required this.user,
    required this.groupTrip,
    required this.attachments,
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
  final User? user;
  final GroupTrip? groupTrip;
  final List<Attachment> attachments;

  PaymentReservationModel copyWith({
    int? id,
    int? userId,
    int? groupTripId,
    int? numberOfPeople,
    String? tripCost,
    String? totalCost,
    String? status,
    int? isPaid,
    dynamic? stripePaymentId,
    dynamic? cancelledAt,
    DateTime? createdAt,
    DateTime? updatedAt,
    User? user,
    GroupTrip? groupTrip,
    List<Attachment>? attachments,
  }) {
    return PaymentReservationModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      groupTripId: groupTripId ?? this.groupTripId,
      numberOfPeople: numberOfPeople ?? this.numberOfPeople,
      tripCost: tripCost ?? this.tripCost,
      totalCost: totalCost ?? this.totalCost,
      status: status ?? this.status,
      isPaid: isPaid ?? this.isPaid,
      stripePaymentId: stripePaymentId ?? this.stripePaymentId,
      cancelledAt: cancelledAt ?? this.cancelledAt,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      user: user ?? this.user,
      groupTrip: groupTrip ?? this.groupTrip,
      attachments: attachments ?? this.attachments,
    );
  }

  factory PaymentReservationModel.fromJson(Map<String, dynamic> json){
    return PaymentReservationModel(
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
      user: json["user"] == null ? null : User.fromJson(json["user"]),
      groupTrip: json["group_trip"] == null ? null : GroupTrip.fromJson(json["group_trip"]),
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
    required this.pivot,
  });

  final int? id;
  final String? name;
  final int? price;
  final int? groupTripId;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final Pivot? pivot;

  Attachment copyWith({
    int? id,
    String? name,
    int? price,
    int? groupTripId,
    DateTime? createdAt,
    DateTime? updatedAt,
    Pivot? pivot,
  }) {
    return Attachment(
      id: id ?? this.id,
      name: name ?? this.name,
      price: price ?? this.price,
      groupTripId: groupTripId ?? this.groupTripId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      pivot: pivot ?? this.pivot,
    );
  }

  factory Attachment.fromJson(Map<String, dynamic> json){
    return Attachment(
      id: json["id"],
      name: json["name"],
      price: json["price"],
      groupTripId: json["group_trip_id"],
      createdAt: DateTime.tryParse(json["created_at"] ?? ""),
      updatedAt: DateTime.tryParse(json["updated_at"] ?? ""),
      pivot: json["pivot"] == null ? null : Pivot.fromJson(json["pivot"]),
    );
  }

}

class Pivot {
  Pivot({
    required this.reservationId,
    required this.attachmentId,
    required this.quantity,
    required this.createdAt,
    required this.updatedAt,
  });

  final int? reservationId;
  final int? attachmentId;
  final int? quantity;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  Pivot copyWith({
    int? reservationId,
    int? attachmentId,
    int? quantity,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return Pivot(
      reservationId: reservationId ?? this.reservationId,
      attachmentId: attachmentId ?? this.attachmentId,
      quantity: quantity ?? this.quantity,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  factory Pivot.fromJson(Map<String, dynamic> json){
    return Pivot(
      reservationId: json["reservation_id"],
      attachmentId: json["attachment_id"],
      quantity: json["quantity"],
      createdAt: DateTime.tryParse(json["created_at"] ?? ""),
      updatedAt: DateTime.tryParse(json["updated_at"] ?? ""),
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
    required this.image,
    required this.gallery,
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
  final String? image;
  final List<String> gallery;
  final DateTime? createdAt;
  final DateTime? updatedAt;
  final double? finalPrice;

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
    double? finalPrice,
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
      image: image ?? this.image,
      gallery: gallery ?? this.gallery,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      finalPrice: finalPrice ?? this.finalPrice,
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
      image: json["image"],
      gallery: json["gallery"] == null ? [] : List<String>.from(json["gallery"]!.map((x) => x)),
      createdAt: DateTime.tryParse(json["created_at"] ?? ""),
      updatedAt: DateTime.tryParse(json["updated_at"] ?? ""),
      finalPrice: json["final_price"].toDouble(),
    );
  }

}

class User {
  User({
    required this.id,
    required this.firstName,
    required this.number,
    required this.email,
    required this.photo,
    required this.nationalnumber,
    required this.address,
    required this.personalPhoto,
    required this.block,
    required this.responsibility,
    required this.groupTripsReservationId,
    required this.createdAt,
    required this.updatedAt,
  });

  final int? id;
  final String? firstName;
  final String? number;
  final String? email;
  final dynamic photo;
  final String? nationalnumber;
  final String? address;
  final String? personalPhoto;
  final int? block;
  final int? responsibility;
  final dynamic groupTripsReservationId;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  User copyWith({
    int? id,
    String? firstName,
    String? number,
    String? email,
    dynamic? photo,
    String? nationalnumber,
    String? address,
    String? personalPhoto,
    int? block,
    int? responsibility,
    dynamic? groupTripsReservationId,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return User(
      id: id ?? this.id,
      firstName: firstName ?? this.firstName,
      number: number ?? this.number,
      email: email ?? this.email,
      photo: photo ?? this.photo,
      nationalnumber: nationalnumber ?? this.nationalnumber,
      address: address ?? this.address,
      personalPhoto: personalPhoto ?? this.personalPhoto,
      block: block ?? this.block,
      responsibility: responsibility ?? this.responsibility,
      groupTripsReservationId: groupTripsReservationId ?? this.groupTripsReservationId,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  factory User.fromJson(Map<String, dynamic> json){
    return User(
      id: json["id"],
      firstName: json["FirstName"],
      number: json["Number"],
      email: json["Email"],
      photo: json["photo"],
      nationalnumber: json["Nationalnumber"],
      address: json["Address"],
      personalPhoto: json["personalPhoto"],
      block: json["Block"],
      responsibility: json["responsibility"],
      groupTripsReservationId: json["Group_trips_Reservation_id"],
      createdAt: DateTime.tryParse(json["created_at"] ?? ""),
      updatedAt: DateTime.tryParse(json["updated_at"] ?? ""),
    );
  }

}
