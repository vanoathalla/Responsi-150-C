class ProductModel {
  final String id;
  final String name;
  final String released;
  final String backgroundImage;
  final double rating;
  final int ratingsCount;
  final int reviewsCount;
  final String updatedAt;

  ProductModel({
    required this.id,
    required this.name,
    required this.released,
    required this.backgroundImage,
    required this.rating,
    required this.ratingsCount,
    required this.reviewsCount,
    required this.updatedAt,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['id']?.toString() ?? '',
      name: json['name'] ?? 'No Name',
      released: json['released'] ?? '-',
      backgroundImage: json['background_image'] ?? '',
      rating: (json['rating'] ?? 0).toDouble(),
      ratingsCount: json['ratings_count'] ?? 0,
      reviewsCount: json['reviews_count'] ?? 0,
      updatedAt: json['updated_at'] ?? '-',
    );
  }
}
