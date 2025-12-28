import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:untitled3/OwnerDashBoard.dart';
import 'package:untitled3/signin.dart';
// import 'package:firebase_core/firebase_core.dart';
// import 'firebase_options.dart';


class Login extends StatefulWidget {
  @override
  _LoginPageState createState() => _LoginPageState();
}

class _LoginPageState extends State<Login> {
  final TextEditingController _usernameController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  void _navigateToSignInScreen(BuildContext context){
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context)=>SignIn(),
      ),
    );
  }
  void _login() {
    String username = _usernameController.text;
    String password = _passwordController.text;

    /// ----------------------------------------
    /// 🔗 هنا سيتم الربط مع الباك لاحقًا
    /// Endpoint المتوقع:
    /// POST /login
    ///
    /// Response مثال:
    /// {
    ///   "token": "...",
    ///   "user": {
    ///     "id": 1,
    ///     "role": "flat_owner"
    ///   }
    /// }
    /// ----------------------------------------

    // 🔴 بيانات مؤقتة (Mock)
    if (username == "owner" && password == "1234") {
      String role = "flat_owner"; // ← قادمة من API لاحقًا

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Login successful".tr)),
      );

      /// ----------------------------------------
      /// 🚦 التوجيه حسب الدور
      /// ----------------------------------------
      if (role == "flat_owner") {
        Navigator.pushReplacement(
          context,
          MaterialPageRoute(
            builder: (_) => const OwnerDashboardPage(),
          ),
        );
      }

    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("user name or password is not correct".tr)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(

        title: Text("login".tr,
          style: TextStyle(
              fontWeight: FontWeight.bold,
              color: Colors.white
          ),),
        backgroundColor: Colors.brown,
      ),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            TextField(
              controller: _usernameController,
              decoration: InputDecoration(
                labelText: 'user name'.tr,
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 16),
            TextField(
              controller: _passwordController,
              obscureText: true,
              decoration: InputDecoration(
                labelText: 'password'.tr,
                border: OutlineInputBorder(),
              ),
            ),
            SizedBox(height: 20),
            FilledButton(
              onPressed: _login,
              child: Text('login'.tr),
              style: FilledButton.styleFrom(minimumSize: Size(double.infinity, 50), backgroundColor: Colors.brown),
            ),
            SizedBox(height: 20),
            TextButton(
              child: Text('you do not have an account? sign up'.tr
              ,style: TextStyle(color: Colors.brown, fontWeight: FontWeight.bold),),
              onPressed:()=> _navigateToSignInScreen(context),
            ),
          ],
        ),
      ),
    );
  }
}
