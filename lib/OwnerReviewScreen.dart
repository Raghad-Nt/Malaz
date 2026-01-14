import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;
import 'package:get/get.dart';

import 'ApartmentService.dart';

/// شاشة عرض تقييمات المستأجرين للمالك
/// ----------------------------------------------------
/// 🔹 هذه الشاشة جاهزة للربط مع الباك لاحقًا
/// 🔹 حاليًا لن تعمل حتى يتم:
///    1. وضع رابط الـ API الصحيح
///    2. تمرير التوكن الحقيقي
///    3. التأكد من وجود Endpoints
class OwnerReviewsScreen extends StatefulWidget {
  const OwnerReviewsScreen({super.key});

  @override
  State<OwnerReviewsScreen> createState() => _OwnerReviewsScreenState();
}

class _OwnerReviewsScreenState extends State<OwnerReviewsScreen> {
  /// ----------------------------------------------------
  /// 📌 متغيرات الحالة
  /// ----------------------------------------------------

  /// قائمة شقق المالك (تأتي من الباك)
  List apartments = [];

  /// قائمة التقييمات (تأتي من الباك)
  List reviews = [];

  /// الشقة المختارة حاليًا
  String? selectedApartmentId;

  /// حالة التحميل
  bool loading = false;

  /// ----------------------------------------------------
  /// 🔗 إعدادات الربط مع الباك
  /// ----------------------------------------------------

  /// ضع رابط الـ API الأساسي هنا
  /// مثال:
  /// https://example.com/api
  final String baseUrl = "http://10.0.2.2:8000/api"; // الرابط الصحيح
  /// ضع التوكن الحقيقي للمستخدم (المالك)
  final String token = "PUT_USER_TOKEN_HERE";

  @override
  void initState() {
    super.initState();

    /// 🚀 عند ربط الباك:
    /// قم باستدعاء هذا التابع لجلب شقق المالك
    /// fetchApartments();
  }

  /// ----------------------------------------------------
  /// 🏠 جلب شقق المالك
  /// Endpoint المتوقع:
  /// GET /owner/apartments
  /// ----------------------------------------------------
  Future<void> fetchApartments() async {

    String? token = await ApartmentService.getToken();

    final response = await http.get(
      Uri.parse("$baseUrl/apartments"),
      headers: {
        "Authorization": "Bearer $token",
        "Accept": "application/json",
      },
    );

    if (response.statusCode == 200) {
      setState(() {
        apartments = json.decode(response.body)['data'];
      });
    }
  }

  /// ----------------------------------------------------
  /// ⭐ جلب تقييمات شقة معينة
  /// Endpoint المتوقع:
  /// GET /reviews?apartment_id={id}
  /// ----------------------------------------------------
  Future<void> fetchReviews(String apartmentId) async {
    setState(() => loading = true);

    final response = await http.get(
      Uri.parse("$baseUrl/reviews?apartment_id=$apartmentId"),
      headers: {
        "Authorization": "Bearer $token",
        "Accept": "application/json",
      },
    );

    if (response.statusCode == 200) {
      setState(() {
        reviews = json.decode(response.body)['data'];
        loading = false;
      });
    }
  }

  /// ----------------------------------------------------
  /// ⭐ Widget لعرض النجوم حسب التقييم
  /// ----------------------------------------------------
  Widget buildStars(int rating) {
    return Row(
      children: List.generate(5, (index) {
        return Icon(
          index < rating ? Icons.star : Icons.star_border,
          color: Colors.amber,
          size: 18,
        );
      }),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("tenant reviews".tr),
        backgroundColor: Colors.brown,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            /// ------------------------------------------------
            /// 🔽 فلتر اختيار الشقة
            /// ------------------------------------------------
            DropdownButtonFormField<String>(
              value: selectedApartmentId,
              hint: Text("choose flat".tr),
              items: apartments.map<DropdownMenuItem<String>>((apartment) {
                return DropdownMenuItem(
                  value: apartment['id'].toString(),
                  child: Text(apartment['title']),
                );
              }).toList(),

              /// ⚠️ عند ربط الباك:
              /// - يتم تحديث الشقة المختارة
              /// - ثم جلب التقييمات الخاصة بها
              onChanged: (value) {
                setState(() {
                  selectedApartmentId = value;
                });

                if (value != null) {
                  fetchReviews(value);
                }
              },
            ),

            const SizedBox(height: 20),

            /// ------------------------------------------------
            /// ⏳ مؤشر التحميل
            /// ------------------------------------------------
            if (loading)
              const Center(child: CircularProgressIndicator()),

            /// ------------------------------------------------
            /// 📭 لا توجد تقييمات
            /// ------------------------------------------------
            if (!loading && reviews.isEmpty && selectedApartmentId != null)
              Text("No reviews for this flat".tr),

            /// ------------------------------------------------
            /// 📋 قائمة التقييمات
            /// ------------------------------------------------
            if (!loading && reviews.isNotEmpty)
              Expanded(
                child: ListView.builder(
                  itemCount: reviews.length,
                  itemBuilder: (context, index) {
                    final review = reviews[index];

                    return Card(
                      margin: const EdgeInsets.only(bottom: 10),
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [

                            /// اسم المستأجر
                            Text(
                              review['user']['name'],
                              style: const TextStyle(
                                fontWeight: FontWeight.bold,
                              ),
                            ),

                            const SizedBox(height: 6),

                            /// ⭐ النجوم
                            buildStars(review['rating']),

                            const SizedBox(height: 6),

                            /// التعليق
                            Text(review['comment'] ?? ''),
                          ],
                        ),
                      ),
                    );
                  },
                ),
              ),
          ],
        ),
      ),
    );
  }
}
