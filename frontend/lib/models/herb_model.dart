class HerbModel {
  final String id;
  final String name;
  final String? scientificName;
  final String? arabicName;
  final String description;
  final List<HerbUse> uses;
  final List<String> benefits;
  final List<String> sideEffects;
  final List<String> contraindications;
  final HerbDosage dosage;
  final List<HerbPreparation> preparation;
  final List<String> images;
  final List<String> categories;
  final List<String> warnings;
  final String? origin;
  final String status;
  final HerbRating rating;
  final int views;
  final DateTime createdAt;
  final DateTime lastUpdated;

  HerbModel({
    required this.id,
    required this.name,
    this.scientificName,
    this.arabicName,
    required this.description,
    required this.uses,
    required this.benefits,
    required this.sideEffects,
    required this.contraindications,
    required this.dosage,
    required this.preparation,
    required this.images,
    required this.categories,
    required this.warnings,
    this.origin,
    required this.status,
    required this.rating,
    required this.views,
    required this.createdAt,
    required this.lastUpdated,
  });

  factory HerbModel.fromJson(Map<String, dynamic> json) {
    return HerbModel(
      id: json['_id'] ?? json['id'] ?? '',
      name: json['name'] ?? '',
      scientificName: json['scientificName'],
      arabicName: json['arabicName'],
      description: json['description'] ?? '',
      uses: (json['uses'] as List<dynamic>?)
          ?.map((use) => HerbUse.fromJson(use))
          .toList() ?? [],
      benefits: List<String>.from(json['benefits'] ?? []),
      sideEffects: List<String>.from(json['sideEffects'] ?? []),
      contraindications: List<String>.from(json['contraindications'] ?? []),
      dosage: HerbDosage.fromJson(json['dosage'] ?? {}),
      preparation: (json['preparation'] as List<dynamic>?)
          ?.map((prep) => HerbPreparation.fromJson(prep))
          .toList() ?? [],
      images: List<String>.from(json['images'] ?? []),
      categories: List<String>.from(json['categories'] ?? []),
      warnings: List<String>.from(json['warnings'] ?? []),
      origin: json['origin'],
      status: json['status'] ?? 'published',
      rating: HerbRating.fromJson(json['rating'] ?? {}),
      views: json['views'] ?? 0,
      createdAt: DateTime.parse(json['createdAt'] ?? DateTime.now().toIso8601String()),
      lastUpdated: DateTime.parse(json['lastUpdated'] ?? DateTime.now().toIso8601String()),
    );
  }

  String get primaryImage => images.isNotEmpty
      ? images.first
      : 'https://images.unsplash.com/photo-1544829099-b9a0c5303bea?w=400';

  double get averageRating => rating.count > 0 ? rating.average : 0.0;

  String get primaryCategory => categories.isNotEmpty ? categories.first : 'General';
}

class HerbUse {
  final String condition;
  final String description;
  final String effectiveness;

  HerbUse({
    required this.condition,
    required this.description,
    required this.effectiveness,
  });

  factory HerbUse.fromJson(Map<String, dynamic> json) {
    return HerbUse(
      condition: json['condition'] ?? '',
      description: json['description'] ?? '',
      effectiveness: json['effectiveness'] ?? 'moderate',
    );
  }
}

class HerbDosage {
  final String adult;
  final String? children;
  final String? elderly;

  HerbDosage({
    required this.adult,
    this.children,
    this.elderly,
  });

  factory HerbDosage.fromJson(Map<String, dynamic> json) {
    return HerbDosage(
      adult: json['adult'] ?? '',
      children: json['children'],
      elderly: json['elderly'],
    );
  }
}

class HerbPreparation {
  final String method;
  final String instructions;

  HerbPreparation({
    required this.method,
    required this.instructions,
  });

  factory HerbPreparation.fromJson(Map<String, dynamic> json) {
    return HerbPreparation(
      method: json['method'] ?? '',
      instructions: json['instructions'] ?? '',
    );
  }
}

class HerbRating {
  final double average;
  final int count;

  HerbRating({
    required this.average,
    required this.count,
  });

  factory HerbRating.fromJson(Map<String, dynamic> json) {
    return HerbRating(
      average: (json['average'] ?? 0.0).toDouble(),
      count: json['count'] ?? 0,
    );
  }
}