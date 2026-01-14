import 'dart:convert';
import 'dart:io';
import 'package:http/http.dart' as http;
import 'package:shared_preferences/shared_preferences.dart';
import '../models/apartment.dart';

class ApartmentService {
  // بدلاً من 127.0.0.1
  static const String baseUrl = "http://10.0.2.2:8000/api";


  static Future<bool> deleteApartment(int apartmentId) async {
    String? token = await getToken();

    try {
      final response = await http.delete(
        Uri.parse("$baseUrl/apartments/$apartmentId"),
        headers: {
          'Accept': 'application/json',
          'Authorization': 'Bearer $token',
        },
      );

      // الباك إند لديك يرجع كود 204 عند الحذف الناجح
      if (response.statusCode == 204 || response.statusCode == 200) {
        return true;
      } else {
        print("Delete Error: ${response.body}");
        return false;
      }
    } catch (e) {
      print("Exception during delete: $e");
      return false;
    }
  }

  // داخل ApartmentService
  static Future<String?> getToken() async {
    SharedPreferences prefs = await SharedPreferences.getInstance();
    return prefs.getString('auth_token'); // هذا هو المفتاح الذي استخدمتِه في الـ Login
  }

  static Future<bool> updateApartment(Apartment apartment, List<File> newImages) async {
    String? token = await getToken();

    // نستخدم POST مع إرسال _method = PUT لأننا نرفع ملفات
    var request = http.MultipartRequest(
        'POST',
        Uri.parse("$baseUrl/apartments/${apartment.id}")
    );

    request.headers.addAll({
      'Accept': 'application/json',
      'Authorization': 'Bearer $token',
    });

    // الحقل السحري الذي أخبرتك عنه في بوستمان
    request.fields['_method'] = 'PUT';

    // إضافة البيانات النصية
    request.fields['title'] = apartment.title;
    request.fields['description'] = apartment.description;
    request.fields['price'] = apartment.price.toString();
    request.fields['province'] = apartment.province;
    request.fields['city'] = apartment.city;
    request.fields['status'] = apartment.status;

    // إضافة المميزات
    for (int i = 0; i < apartment.features.length; i++) {
      request.fields['features[$i]'] = apartment.features[i];
    }

    // إضافة الصور الجديدة إن وجدت
    for (var file in newImages) {
      request.files.add(
        await http.MultipartFile.fromPath('images[]', file.path),
      );
    }

    var streamedResponse = await request.send();
    var response = await http.Response.fromStream(streamedResponse);

    if (streamedResponse.statusCode == 200) {
      return true;
    } else {
      print("Update Error: ${response.body}");
      return false;
    }
  }

  static Future<List<Apartment>> getApartments() async {
    String? token = await getToken();

    // أضفنا ?per_page=100 لنطلب من السيرفر إرسال 100 عنصر دفعة واحدة
    final response = await http.get(
      Uri.parse("$baseUrl/apartments?per_page=100"),
      headers: {
        'Accept': 'application/json',
        'Authorization': 'Bearer $token',
      },
    );

    if (response.statusCode == 200) {
      var responseData = json.decode(response.body);

      // ملاحظة هامة: بما أنك تستخدمين paginate في الباك-إند
      // فإن البيانات تكون داخل مفتاح اسمه 'data'
      List<dynamic> data = responseData['data'];

      return data.map((json) => Apartment.fromJson(json)).toList();
    } else {
      print("Error fetching: ${response.statusCode}");
      throw Exception("Failed to load apartments");
    }
  }
  // دالة إضافة شقة جديدة
  static Future<bool> addApartment(Apartment apartment, List<File> imageFiles) async {
    String? token = await getToken();
    var request = http.MultipartRequest('POST', Uri.parse("$baseUrl/apartments"));

    // إضافة الرؤوس (Headers)
    request.headers.addAll({
      'Accept': 'application/json',
      'Authorization': 'Bearer $token',
    });

    // إضافة الحقول النصية
    request.fields['title'] = apartment.title;
    request.fields['description'] = apartment.description;
    request.fields['price'] = apartment.price.toString();
    request.fields['province'] = apartment.province;
    request.fields['city'] = apartment.city;
    request.fields['status'] = apartment.status;

    // إضافة المميزات كمصفوفة (Features)
    for (int i = 0; i < apartment.features.length; i++) {
      request.fields['features[$i]'] = apartment.features[i];
    }

    // إضافة الصور (Multipart Files)
    for (var file in imageFiles) {
      var stream = http.ByteStream(file.openRead());
      var length = await file.length();
      var multipartFile = http.MultipartFile(
        'images[]', // يجب أن يطابق الاسم المتوقع في الباك-إند
        stream,
        length,
        filename: file.path.split('/').last,
      );
      request.files.add(multipartFile);
    }

    // إرسال الطلب واستلام الرد
    var streamedResponse = await request.send();
    var response = await http.Response.fromStream(streamedResponse);

    if (streamedResponse.statusCode == 201) {
      return true;
    } else {
      print("Failed to add apartment: ${response.body}");
      return false;
    }
  }
}