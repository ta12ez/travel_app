class UserPointsModel {
  final int totalPoints;
  final List<PointDetail> details;

  UserPointsModel({
    required this.totalPoints,
    required this.details,
  });

  factory UserPointsModel.fromJson(Map<String, dynamic> json) {
    return UserPointsModel(
      totalPoints: json['total_points'],
      details: List<PointDetail>.from(
        (json['details'] as List).map((e) => PointDetail.fromJson(e)),
      ),
    );
  }
}
class PointDetail {
  final String actionType;
  final int points;
  final String date;

  PointDetail({
    required this.actionType,
    required this.points,
    required this.date,
  });

  factory PointDetail.fromJson(Map<String, dynamic> json) {
    return PointDetail(
      actionType: json['action_type'],
      points: json['points'],
      date: json['date'],
    );
  }
}