class ChallengeModel {
  final int id;
  final String name;
  final String condition;
  final DateTime createdAt;
  final DateTime updatedAt;
  final bool isExpanded;

  ChallengeModel({
    required this.id,
    required this.name,
    required this.condition,
    required this.createdAt,
    required this.updatedAt,
    this.isExpanded = false,
  });

  factory ChallengeModel.fromJson(Map<String, dynamic> json) {
    return ChallengeModel(
      id: json['id'],
      name: json['name'],
      condition: json['Competition_condition'],
      createdAt: DateTime.parse(json['created_at']),
      updatedAt: DateTime.parse(json['updated_at']),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'Competition_condition': condition,
      'created_at': createdAt.toIso8601String(),
      'updated_at': updatedAt.toIso8601String(),
    };
  }

  ChallengeModel copyWith({
    int? id,
    String? name,
    String? condition,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? isExpanded,
  }) {
    return ChallengeModel(
      id: id ?? this.id,
      name: name ?? this.name,
      condition: condition ?? this.condition,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      isExpanded: isExpanded ?? this.isExpanded,
    );
  }
}
