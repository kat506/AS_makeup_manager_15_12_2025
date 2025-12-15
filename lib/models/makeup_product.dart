class MakeupProduct {
  final int? id;
  final String name;
  final String brand;
  final double price;
  final String category;

  MakeupProduct({
    this.id,
    required this.name,
    required this.brand,
    required this.price,
    required this.category,
  });

  factory MakeupProduct.fromJson(Map<String, dynamic> json) {
    return MakeupProduct(
      id: json['id'],
      name: json['name'],
      brand: json['brand'],
      price: (json['price'] as num).toDouble(),
      category: json['category'],
    );
  }

  // 🔥 SOLO PARA CREATE (SIN ID)
  Map<String, dynamic> toCreateJson() {
    return {
      'name': name,
      'brand': brand,
      'price': price,
      'category': category,
    };
  }

  // 🔥 PARA UPDATE (CON ID)
  Map<String, dynamic> toUpdateJson() {
    return {
      'id': id,
      'name': name,
      'brand': brand,
      'price': price,
      'category': category,
    };
  }
}