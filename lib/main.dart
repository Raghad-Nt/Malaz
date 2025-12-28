import 'package:firebase_core/firebase_core.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get/get.dart';
import 'package:untitled3/firebase_options.dart';
import 'LanguagePage.dart';
import 'locale.dart';
import 'locale_controller.dart';
import 'theme_controller.dart';


final FlutterLocalNotificationsPlugin notifications =
FlutterLocalNotificationsPlugin();


Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  await Firebase.initializeApp(
    options: DefaultFirebaseOptions.currentPlatform,
  );

  // تهيئة الإشعارات
  const AndroidInitializationSettings androidSettings =
  AndroidInitializationSettings('@mipmap/ic_launcher');

  await notifications.initialize(
    const InitializationSettings(android: androidSettings),
  );

  // السماح بالإشعارات
  await FirebaseMessaging.instance.requestPermission();

  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    // تسجيل الكنترولرز
    Get.put(LocaleController());
    Get.put(ThemeController());

    return GetBuilder<ThemeController>(
      builder: (themeController) {
        return GetMaterialApp(
          debugShowCheckedModeBanner: false,

          // 🌙☀️ الثيم
          theme: ThemeData.light(),
          darkTheme: ThemeData.dark(),
          themeMode: themeController.themeMode,

          // 🌍 اللغة (كما هي بدون تغيير)
          translations: MyLocale(),
          locale: Get.deviceLocale,
          fallbackLocale: const Locale('en'),

          home: LanguagePage(),
        );
      },
    );
  }
}
