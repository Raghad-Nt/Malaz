// models/booking.dart
import "package:untitled3/models/apartment.dart";

class Booking {
  final int id;
  final String startDate;
  final String endDate;
  final String status;
  final double totalPrice;
  final Apartment apartment;

  Booking({
    required this.id,
    required this.startDate,
    required this.endDate,
    required this.status,
    required this.totalPrice,
    required this.apartment,
  });

  factory Booking.fromJson(Map<String, dynamic> json) {
    return Booking(
      id: json['id'],
      startDate: json['start_date'],
      endDate: json['end_date'],
      status: json['status'],
      totalPrice: (json['total_price'] as num).toDouble(),
      apartment: Apartment.fromJson(json['apartment']),
    );
  }
}
