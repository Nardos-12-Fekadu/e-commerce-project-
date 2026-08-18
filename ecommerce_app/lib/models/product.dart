class Product {
  final int id;
  final String title;
  final double price;
  final String description;
  final String category;
  final String image;
  final double rating;
  final int ratingCount;

  Product({
    required this.id,
    required this.title,
    required this.price,
    required this.description,
    required this.category,
    required this.image,
    required this.rating,
    required this.ratingCount,
  });

  // Calculate a realistic discount percentage based on product ID
  int get discountPercent {
    final discounts = [0, 15, 20, 10, 25, 30, 0, 12, 18, 0];
    return discounts[id % discounts.length];
  }

  bool get hasDiscount => discountPercent > 0;

  double get originalPrice {
    if (!hasDiscount) return price;
    return price / (1 - discountPercent / 100);
  }

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'],
      title: json['title'],
      price: (json['price'] as num).toDouble(),
      description: json['description'],
      category: json['category'],
      image: json['image'],
      rating: (json['rating']['rate'] as num).toDouble(),
      ratingCount: json['rating']['count'],
    );
  }
}