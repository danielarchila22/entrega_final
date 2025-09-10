class RequestProduct {
  final String name;
  final String description;
  final double price;
  final String category;

  RequestProduct({
    required this.name,
    required this.description,
    required this.price,
    required this.category,
  });

  factory RequestProduct.fromJson(Map<String, dynamic> json) => RequestProduct(
        name: json['name'] as String? ?? '',
        description: json['description'] as String? ?? '',
        price: (json['price'] is int) ? (json['price'] as int).toDouble() : (json['price'] as num).toDouble(),
        category: json['category'] as String? ?? '',
      );

  Map<String, dynamic> toJson() => {
        'name': name,
        'description': description,
        'price': price,
        'category': category,
      };
}