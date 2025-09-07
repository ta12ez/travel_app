class DiscountCodeModel {
  DiscountCodeModel({
    required this.status,
    required this.message,
    required this.originalPrice,
    required this.discountPercentage,
    required this.discountAmount,
    required this.finalPrice,
  });

  final String? status;
  final String? message;
  final String? originalPrice;
  final String? discountPercentage;
  final String? discountAmount;
  final String? finalPrice;

  DiscountCodeModel copyWith({
    String? status,
    String? message,
    String? originalPrice,
    String? discountPercentage,
    String? discountAmount,
    String? finalPrice,
  }) {
    return DiscountCodeModel(
      status: status ?? this.status,
      message: message ?? this.message,
      originalPrice: originalPrice ?? this.originalPrice,
      discountPercentage: discountPercentage ?? this.discountPercentage,
      discountAmount: discountAmount ?? this.discountAmount,
      finalPrice: finalPrice ?? this.finalPrice,
    );
  }

  factory DiscountCodeModel.fromJson(Map<String, dynamic> json){
    return DiscountCodeModel(
      status: json["status"],
      message: json["message"],
      originalPrice: json["original_price"].toString(),
      discountPercentage: json["discount_percentage"].toString(),
      discountAmount: json["discount_amount"].toString(),
      finalPrice: json["final_price"].toString(),
    );
  }

}
