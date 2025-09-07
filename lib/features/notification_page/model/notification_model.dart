class NotificationModel {
  NotificationModel({
    required this.id,
    required this.userId,
    required this.title,
    required this.body,
    required this.data,
    required this.isRead,
    required this.createdAt,
    required this.updatedAt,
  });

  final int? id;
  final int? userId;
  final String? title;
  final String? body;
  final Data? data;
  final int? isRead;
  final DateTime? createdAt;
  final DateTime? updatedAt;

  NotificationModel copyWith({
    int? id,
    int? userId,
    String? title,
    String? body,
    Data? data,
    int? isRead,
    DateTime? createdAt,
    DateTime? updatedAt,
  }) {
    return NotificationModel(
      id: id ?? this.id,
      userId: userId ?? this.userId,
      title: title ?? this.title,
      body: body ?? this.body,
      data: data ?? this.data,
      isRead: isRead ?? this.isRead,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
    );
  }

  factory NotificationModel.fromJson(Map<String, dynamic> json){
    return NotificationModel(
      id: json["id"],
      userId: json["user_id"],
      title: json["title"],
      body: json["body"],
      data: json["data"] == null ? null : Data.fromJson(json["data"]),
      isRead: json["is_read"],
      createdAt: DateTime.tryParse(json["created_at"] ?? ""),
      updatedAt: DateTime.tryParse(json["updated_at"] ?? ""),
    );
  }

}

class Data {
  Data({
    required this.reservationId,
  });

  final int? reservationId;

  Data copyWith({
    int? reservationId,
  }) {
    return Data(
      reservationId: reservationId ?? this.reservationId,
    );
  }

  factory Data.fromJson(Map<String, dynamic> json){
    return Data(
      reservationId: json["reservation_id"],
    );
  }

}
