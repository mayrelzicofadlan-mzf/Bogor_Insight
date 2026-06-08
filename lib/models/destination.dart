class Destination {
  final String id;
  final String name;
  final String category;
  final String description;
  final String address;
  final double latitude;
  final double longitude;
  final double rating;
  final String imageUrl;
  final List<String> tags;
  final String operationalHours;
  final String ticketPrice;
  final String contactInfo;
  final bool isFavorite;

  const Destination({
    required this.id,
    required this.name,
    required this.category,
    required this.description,
    required this.address,
    required this.latitude,
    required this.longitude,
    required this.rating,
    required this.imageUrl,
    required this.tags,
    required this.operationalHours,
    required this.ticketPrice,
    this.contactInfo = '',
    this.isFavorite = false,
  });

  Destination copyWith({bool? isFavorite}) {
    return Destination(
      id: id,
      name: name,
      category: category,
      description: description,
      address: address,
      latitude: latitude,
      longitude: longitude,
      rating: rating,
      imageUrl: imageUrl,
      tags: tags,
      operationalHours: operationalHours,
      ticketPrice: ticketPrice,
      contactInfo: contactInfo,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }
}

class CulinarySpot {
  final String id;
  final String name;
  final String type;
  final String description;
  final String address;
  final double latitude;
  final double longitude;
  final double rating;
  final String imageUrl;
  final List<String> menu;
  final String priceRange;
  final String operationalHours;
  final bool isFavorite;

  const CulinarySpot({
    required this.id,
    required this.name,
    required this.type,
    required this.description,
    required this.address,
    required this.latitude,
    required this.longitude,
    required this.rating,
    required this.imageUrl,
    required this.menu,
    required this.priceRange,
    required this.operationalHours,
    this.isFavorite = false,
  });

  CulinarySpot copyWith({bool? isFavorite}) {
    return CulinarySpot(
      id: id,
      name: name,
      type: type,
      description: description,
      address: address,
      latitude: latitude,
      longitude: longitude,
      rating: rating,
      imageUrl: imageUrl,
      menu: menu,
      priceRange: priceRange,
      operationalHours: operationalHours,
      isFavorite: isFavorite ?? this.isFavorite,
    );
  }
}

enum PlaceCategory {
  all,
  alam,
  budaya,
  museum,
  kuliner,
}

extension PlaceCategoryExt on PlaceCategory {
  String get label {
    switch (this) {
      case PlaceCategory.all: return 'Semua';
      case PlaceCategory.alam: return 'Alam';
      case PlaceCategory.budaya: return 'Budaya';
      case PlaceCategory.museum: return 'Museum';
      case PlaceCategory.kuliner: return 'Kuliner';
    }
  }

  String get icon {
    switch (this) {
      case PlaceCategory.all: return '🗺️';
      case PlaceCategory.alam: return '🌿';
      case PlaceCategory.budaya: return '🏛️';
      case PlaceCategory.museum: return '🏺';
      case PlaceCategory.kuliner: return '🍜';
    }
  }
}
