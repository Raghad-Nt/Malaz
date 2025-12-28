class Apartment {
  int? id;
  String title;
  String description;
  double price;
  String location;
  String province;
  String city;
  List<String> features;
  String status;
  List<String> images;
  int? ownerId;
  DateTime? createdAt;
  DateTime? updatedAt;

  Apartment({
    this.id,
    required this.title,
    required this.description,
    required this.price,
    required this.location,
    required this.province,
    required this.city,
    required this.features,
    required this.status,
    required this.images,
    this.ownerId,
    this.createdAt,
    this.updatedAt,
  });

  // دالة لتحويل البيانات من Map إلى Apartment
  factory Apartment.fromJson(Map<String, dynamic> json) {
    return Apartment(
      id: json['id'] ?? 0,
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      price: (json['price'] is int)
          ? (json['price'] as int).toDouble()
          : json['price'] ?? 0.0,
      location: json['location'] ?? '',
      province: json['province'] ?? '',
      city: json['city'] ?? '',
      features: List<String>.from(json['features'] ?? []),
      status: json['status'] ?? 'available',
      images: List<String>.from(json['images'] ?? []),
      ownerId: json['owner_id'] ?? 0,
      createdAt: json['created_at'] != null
          ? DateTime.parse(json['created_at'])
          : null,
      updatedAt: json['updated_at'] != null
          ? DateTime.parse(json['updated_at'])
          : null,
    );
  }

  // دالة لتحويل Apartment إلى Map
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'title': title,
      'description': description,
      'price': price,
      'location': location,
      'province': province,
      'city': city,
      'features': features,
      'status': status,
      'images': images,
      'owner_id': ownerId,
      'created_at': createdAt?.toIso8601String(),
      'updated_at': updatedAt?.toIso8601String(),
    };
  }
}