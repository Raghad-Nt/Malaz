// pages/booking_details_page.dart
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get/get.dart';
import 'package:untitled3/main.dart';
import 'package:untitled3/models/booking.dart';

class BookingDetailsPage extends StatelessWidget {
  final Booking booking;

  const BookingDetailsPage({Key? key, required this.booking})
      : super(key: key);

  @override
  Widget build(BuildContext context) {
    final apartment = booking.apartment;

    return Scaffold(
      appBar: AppBar(
        title: Text('Booking Details'.tr),
        backgroundColor: Colors.brown,
      ),
      body: SingleChildScrollView(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // معلومات الشقة
            _sectionTitle('Apartment Info'.tr),
            _infoRow('Title'.tr, apartment.title),
            _infoRow(
              'Location'.tr,
              '${apartment.city} - ${apartment.province}',
            ),
            _infoRow(
              'Price / night'.tr,
              '${apartment.price} \$',
            ),

            SizedBox(height: 20),

            // معلومات الحجز
            _sectionTitle('Booking Info'.tr),
            _infoRow('Start Date'.tr, booking.startDate),
            _infoRow('End Date'.tr, booking.endDate),
            _infoRow(
              'Total Price'.tr,
              '${booking.totalPrice} \$',
            ),
            _statusChip(booking.status),

            if (booking.status == 'pending') ...[
              SizedBox(height: 30),
              Row(
                children: [
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context, 'confirmed');
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.green,
                        padding: EdgeInsets.symmetric(vertical: 14),
                      ),
                      child: Text('Accept'.tr),
                    ),
                  ),
                  SizedBox(width: 10),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        Navigator.pop(context, 'rejected');
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.red,
                        padding: EdgeInsets.symmetric(vertical: 14),
                      ),
                      child: Text('Reject'.tr),
                    ),
                  ),
                ],
              ),
            ]
          ],
        ),
      ),
    );
  }

  // عنوان القسم
  Widget _sectionTitle(String text) {
    return Text(
      text,
      style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
    );
  }

  // سطر معلومات (عنوان + قيمة)
  Widget _infoRow(String label, String value) {
    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 6),
      child: Row(
        children: [
          Expanded(
            flex: 3,
            child: Text(
              label,
              style: TextStyle(color: Colors.grey[700]),
            ),
          ),
          Expanded(
            flex: 5,
            child: Text(
              value,
              style: TextStyle(fontWeight: FontWeight.w500),
            ),
          ),
        ],
      ),
    );
  }

  // شارة حالة الحجز
  Widget _statusChip(String status) {
    final color = status == 'confirmed'
        ? Colors.green
        : status == 'rejected'
        ? Colors.red
        : Colors.orange;

    return Chip(
      label: Text(status.tr),
      backgroundColor: color.withOpacity(0.15),
      labelStyle: TextStyle(color: color),
    );
  }
}
