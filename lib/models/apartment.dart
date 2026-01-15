class Apartment {
  int? id;
  String title;
  String description;
  double price;
  //String location;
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
    //required this.location,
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
    // دالة داخلية لتنظيف السعر وتحويله إلى رقم
    double parsePrice(dynamic price) {
      if (price == null) return 0.0;
      if (price is num) return price.toDouble();

      // إذا كان السعر String (مثل $1,500.00) نقوم بحذف الرموز
      String priceString = price.toString()
          .replaceAll('\$', '')
          .replaceAll(',', '')
          .trim();

      return double.tryParse(priceString) ?? 0.0;
    }

    return Apartment(
      id: json['id'],
      title: json['title'] ?? '',
      description: json['description'] ?? '',
      // استخدام الدالة المنظفة هنا
      price: parsePrice(json['price']),
      province: json['province'] ?? '',
      city: json['city'] ?? '',
      //location: json['location'] ?? '',
      // معالجة الصور والتأكد من أنها قائمة
      images: json['images'] != null
          ? List<String>.from(json['images'].map((i) => i['image_path'] ?? i))
          : [],
      // معالجة المميزات
      features: json['features'] != null
          ? List<String>.from(json['features'])
          : [],
      status: json['status'] ?? 'available',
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
      //'location': location,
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