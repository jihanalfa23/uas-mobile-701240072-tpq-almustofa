class Paket {
  final int id;
  final String name;
  final String category;
  final int price;
  final String unit;
  final int meetings;
  final String frequency;
  final String description;
  final List<String> features;
  final String image;
  final bool isPopular;

  Paket({
    required this.id,
    required this.name,
    required this.category,
    required this.price,
    required this.unit,
    required this.meetings,
    required this.frequency,
    required this.description,
    required this.features,
    required this.image,
    required this.isPopular,
  });

  // JSON (Map) -> objek Paket
  factory Paket.fromJson(Map<String, dynamic> json) {
    return Paket(
      id: json['id'],
      name: json['name'],
      category: json['category'],
      price: json['price'],
      unit: json['unit'],
      meetings: json['meetings'],
      frequency: json['frequency'],
      description: json['description'],
      features: List<String>.from(json['features']),
      image: json['image'],
      isPopular: json['is_popular'] ?? false,
    );
  }

  // objek Paket -> JSON (Map)
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'category': category,
      'price': price,
      'unit': unit,
      'meetings': meetings,
      'frequency': frequency,
      'description': description,
      'features': features,
      'image': image,
      'is_popular': isPopular,
    };
  }
}