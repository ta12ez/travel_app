class DiscountPointModel {
  DiscountPointModel({
    required this.pointsUsed,
    required this.discountAmount,
    required this.newPrice,
  });

  final String? pointsUsed;
  final String? discountAmount;
  final String? newPrice;

  DiscountPointModel copyWith({
    String? pointsUsed,
    String? discountAmount,
    String? newPrice,
  }) {
    return DiscountPointModel(
      pointsUsed: pointsUsed ?? this.pointsUsed,
      discountAmount: discountAmount ?? this.discountAmount,
      newPrice: newPrice ?? this.newPrice,
    );
  }

  factory DiscountPointModel.fromJson(Map<String, dynamic> json){
    return DiscountPointModel(
      pointsUsed: json["points_used"]?.toString(),
      discountAmount: json["discount_amount"]?.toString(),
      newPrice: json["new_price"]?.toString(),
    );
  }

}
