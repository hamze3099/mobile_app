class Destination {
  final String id;
  final String name;
  final String country;
  final String category;
  final String imageUrl;
  final double rating;
  final int reviewsCount;
  final double pricePerDay;
  final String description;
  final List<String> highlights;
  final String bestSeason;
  final double latitude;
  final double longitude;
  bool isFavorite;

  Destination({
    required this.id,
    required this.name,
    required this.country,
    required this.category,
    required this.imageUrl,
    required this.rating,
    required this.reviewsCount,
    required this.pricePerDay,
    required this.description,
    required this.highlights,
    required this.bestSeason,
    required this.latitude,
    required this.longitude,
    this.isFavorite = false,
  });

  Destination copyWith({
    String? id,
    String? name,
    String? country,
    String? category,
    String? imageUrl,
    double? rating,
    int? reviewsCount,
    double? pricePerDay,
    String? description,
    List<String>? highlights,
    String? bestSeason,
    double? latitude,
    double? longitude,
    bool? isFavorite,
  }) {
    return Destination(
      id: id ?? this.id,
      name: name ?? this.name,
      country: country ?? this.country,
      category: category ?? this.category,
      imageUrl: imageUrl ?? this.imageUrl,
      rating: rating ?? this.rating,
      reviewsCount: reviewsCount ?? this.reviewsCount,
      pricePerDay: pricePerDay ?? this.pricePerDay,
      description: description ?? this.description,
      highlights: highlights ?? this.highlights,
      bestSeason: bestSeason ?? this.bestSeason,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }
}
