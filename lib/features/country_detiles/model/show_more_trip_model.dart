class TripModel {
  final String name;
  final String image;
  final double price;
  final double rating;
  final String activity;
  bool isFavorite;

  TripModel({
    required this.name,
    required this.image,
    required this.price,
    required this.rating,
    required this.activity,
    this.isFavorite = false,
  });
}
