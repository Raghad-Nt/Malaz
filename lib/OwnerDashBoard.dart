import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:untitled3/ApartmentsListPage.dart';
import 'package:untitled3/OwnerBookingPage.dart';
import 'package:untitled3/OwnerReviewScreen.dart';
import 'package:untitled3/WalletPage.dart';
import 'package:untitled3/theme_controller.dart';

import 'login.dart';

/// ------------------------------------------------------
/// 🏠 Owner Dashboard Page
/// ------------------------------------------------------
/// هذه الصفحة هي لوحة التحكم الرئيسية لمالك العقارات
///
/// 🔗 عند ربط الباك:
/// - سيتم جلب الإحصائيات من API واحد أو عدة Endpoints
/// - القيم الموجودة حاليًا هي Mock Data فقط
///
class OwnerDashboardPage extends StatelessWidget {
  const OwnerDashboardPage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {

    /// --------------------------------------------------
    /// 📊 بيانات مؤقتة (Mock Data)
    /// --------------------------------------------------
    /// 🔴 عند ربط الباك:
    /// استبدل هذه القيم بنتيجة API
    ///
    /// مثال Endpoint:
    /// GET /owner/dashboard
    ///
    /// Response المتوقع:
    /// {
    ///   "total_revenue": 25000,
    ///   "new_bookings": 3,
    ///   "apartments_count": 7,
    ///   "average_rating": 4.6
    /// }
    ///
    final double totalRevenue = 25000;
    final int newBookings = 3;
    final int totalApartments = 7;
    final double averageRating = 4.6;

    Future<void> logout(BuildContext context) async {
      SharedPreferences prefs = await SharedPreferences.getInstance();

      // 1. مسح البيانات المحفوظة محلياً في الموبايل
      await prefs.remove('auth_token');
      await prefs.remove('user_role');
      await prefs.setBool('is_logged_in', false);

      // 2. توجيه المستخدم لصفحة تسجيل الدخول ومسح التاريخ (لضمان عدم رجوعه بالخلف)
      Get.offAll(() => Login());

      Get.snackbar(
          "Logout".tr,
          "Logged out successfully".tr,
          backgroundColor: Colors.green,
          colorText: Colors.white
      );
    }

    return Scaffold(
      appBar: AppBar(
        title: Text('Owner Dashboard'.tr),
        backgroundColor: Colors.brown,
        centerTitle: true,
        actions: [
      IconButton(
      icon: Icon(Icons.brightness_6),
      onPressed: () {
        Get.find<ThemeController>().toggleTheme();
      },
    ),
          IconButton(
            icon: Icon(Icons.logout),
            onPressed: () => logout(context),
          ),
        ],
      ),
      body:SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [

            /// --------------------------------------------------
            /// 🧾 قسم الإحصائيات السريعة
            /// --------------------------------------------------
            /// كل كرت يمثل قيمة قادمة من الباك
            ///
            Row(
              children: [
                _statCard(
                  title: 'Total Revenue'.tr,
                  value: '$totalRevenue \$',
                  icon: Icons.attach_money,
                  color: Colors.green,
                ),
                _statCard(
                  title: 'New Bookings'.tr,
                  value: newBookings.toString(),
                  icon: Icons.book_online,
                  color: Colors.orange,
                ),
              ],
            ),

            const SizedBox(height: 15),

            Row(
              children: [
                _statCard(
                  title: 'Apartments'.tr,
                  value: totalApartments.toString(),
                  icon: Icons.apartment,
                  color: Colors.blue,
                ),
                _statCard(
                  title: 'Reviews'.tr,
                  value: '$averageRating ★',
                  icon: Icons.star,
                  color: Colors.amber,
                ),
              ],
            ),

            const SizedBox(height: 30),

            /// --------------------------------------------------
            /// 🚀 Quick Actions
            /// --------------------------------------------------
            /// أزرار تنقل سريعة لشاشات موجودة بالفعل
            ///
            Text(
              'Quick Actions'.tr,
              style: const TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
            ),
            const SizedBox(height: 15),

            /// 🏢 الانتقال لقائمة الشقق
            _actionTile(
              icon: Icons.apartment,
              title: 'My Apartments'.tr,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => ApartmentsListPage()),
                );
              },
            ),

            /// 📅 الانتقال لطلبات الحجز
            _actionTile(
              icon: Icons.book_online,
              title: 'Booking Requests'.tr,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => OwnerBookingsPage()),
                );
              },
            ),

            /// ⭐ الانتقال للتقييمات
            _actionTile(
              icon: Icons.star,
              title: 'Tenant Reviews'.tr,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => OwnerReviewsScreen()),
                );
              },
            ),

            /// 💰 الانتقال للمحفظة
            _actionTile(
              icon: Icons.account_balance_wallet,
              title: 'Wallet'.tr,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (_) => WalletPage(userId: 1),
                  ),
                );
              },
            ),
          ],
        ),
      ),
      ),
    );
  }

  /// --------------------------------------------------
  /// 📊 Widget كرت الإحصائية
  /// --------------------------------------------------
  /// يستقبل القيم القادمة من API ويعرضها
  ///
  Widget _statCard({
    required String title,
    required String value,
    required IconData icon,
    required Color color,
  }) {
    return Expanded(
      child: Card(
        elevation: 4,
        shape: RoundedRectangleBorder(
          borderRadius: BorderRadius.circular(15),
        ),
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            children: [
              Icon(icon, size: 40, color: color),
              const SizedBox(height: 10),
              Text(
                value,
                style: TextStyle(
                  fontSize: 20,
                  fontWeight: FontWeight.bold,
                  color: color,
                ),
              ),
              const SizedBox(height: 5),
              Text(
                title,
                style: const TextStyle(color: Colors.grey),
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// --------------------------------------------------
  /// ➡️ عنصر تنقل (ListTile)
  /// --------------------------------------------------
  /// يستخدم للانتقال بين صفحات النظام
  ///
  Widget _actionTile({
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return Card(
      margin: const EdgeInsets.only(bottom: 10),
      child: ListTile(
        leading: Icon(icon, color: Colors.brown),
        title: Text(title),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: onTap,
      ),
    );
  }
}
