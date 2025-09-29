class ProductModel {
  final String id;
  final String name;
  final String description;
  final String shortDescription;
  final String sku;
  final String category;
  final String? subCategory;
  final String brand;
  final String manufacturer;
  final ProductPrice price;
  final ProductInventory inventory;
  final List<ProductImage> images;
  final List<String> ingredients;
  final ProductUsage usage;
  final List<String> warnings;
  final String status;
  final bool featured;
  final ProductRating rating;
  final int views;
  final DateTime createdAt;

  ProductModel({
    required this.id,
    required this.name,
    required this.description,
    required this.shortDescription,
    required this.sku,
    required this.category,
    this.subCategory,
    required this.brand,
    required this.manufacturer,
    required this.price,
    required this.inventory,
    required this.images,
    required this.ingredients,
    required this.usage,
    required this.warnings,
    required this.status,
    required this.featured,
    required this.rating,
    required this.views,
    required this.createdAt,
  });

  factory ProductModel.fromJson(Map<String, dynamic> json) {
    return ProductModel(
      id: json['_id'] ?? json['id'] ?? '',
      name: json['name'] ?? '',
      description: json['description'] ?? '',
      shortDescription: json['shortDescription'] ?? '',
      sku: json['sku'] ?? '',
      category: json['category'] ?? '',
      subCategory: json['subCategory'],
      brand: json['brand'] ?? '',
      manufacturer: json['manufacturer'] ?? '',
      price: ProductPrice.fromJson(json['price'] ?? {}),
      inventory: ProductInventory.fromJson(json['inventory'] ?? {}),
      images: (json['images'] as List<dynamic>?)
          ?.map((img) => ProductImage.fromJson(img))
          .toList() ?? [],
      ingredients: List<String>.from(json['ingredients']?.map((i) => i['name']) ?? []),
      usage: ProductUsage.fromJson(json['usage'] ?? {}),
      warnings: List<String>.from(json['warnings'] ?? []),
      status: json['status'] ?? 'published',
      featured: json['featured'] ?? false,
      rating: ProductRating.fromJson(json['rating'] ?? {}),
      views: json['views'] ?? 0,
      createdAt: DateTime.parse(json['createdAt'] ?? DateTime.now().toIso8601String()),
    );
  }

  String get primaryImage => images.isNotEmpty
      ? images.first.url
      : 'https://images.unsplash.com/photo-1471193945509-9ad0617afabf?w=400';

  double get currentPrice => price.sale ?? price.regular;

  double get averageRating => rating.count > 0 ? rating.average : 0.0;

  bool get hasDiscount => price.sale != null && price.sale! < price.regular;

  double get discountPercentage {
    if (!hasDiscount) return 0;
    return ((price.regular - price.sale!) / price.regular * 100);
  }

  bool get isInStock => inventory.inStock && inventory.quantity > 0;

  bool get isLowStock => inventory.quantity <= inventory.lowStockThreshold && inventory.quantity > 0;
}

class ProductPrice {
  final double regular;
  final double? sale;
  final String currency;

  ProductPrice({
    required this.regular,
    this.sale,
    required this.currency,
  });

  factory ProductPrice.fromJson(Map<String, dynamic> json) {
    return ProductPrice(
      regular: (json['regular'] ?? 0.0).toDouble(),
      sale: json['sale']?.toDouble(),
      currency: json['currency'] ?? 'JOD',
    );
  }
}

class ProductInventory {
  final int quantity;
  final int lowStockThreshold;
  final bool inStock;

  ProductInventory({
    required this.quantity,
    required this.lowStockThreshold,
    required this.inStock,
  });

  factory ProductInventory.fromJson(Map<String, dynamic> json) {
    return ProductInventory(
      quantity: json['quantity'] ?? 0,
      lowStockThreshold: json['lowStockThreshold'] ?? 10,
      inStock: json['inStock'] ?? false,
    );
  }
}

class ProductImage {
  final String url;
  final String? alt;
  final bool isPrimary;

  ProductImage({
    required this.url,
    this.alt,
    required this.isPrimary,
  });

  factory ProductImage.fromJson(Map<String, dynamic> json) {
    return ProductImage(
      url: json['url'] ?? '',
      alt: json['alt'],
      isPrimary: json['isPrimary'] ?? false,
    );
  }
}

class ProductUsage {
  final String instructions;
  final String? dosage;
  final String? frequency;
  final String? duration;

  ProductUsage({
    required this.instructions,
    this.dosage,
    this.frequency,
    this.duration,
  });

  factory ProductUsage.fromJson(Map<String, dynamic> json) {
    return ProductUsage(
      instructions: json['instructions'] ?? '',
      dosage: json['dosage'],
      frequency: json['frequency'],
      duration: json['duration'],
    );
  }
}

class ProductRating {
  final double average;
  final int count;

  ProductRating({
    required this.average,
    required this.count,
  });

  factory ProductRating.fromJson(Map<String, dynamic> json) {
    return ProductRating(
      average: (json['average'] ?? 0.0).toDouble(),
      count: json['count'] ?? 0,
    );
  }
}