import 'dart:io';
import 'package:flutter/material.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get/get.dart';
import 'package:image_picker/image_picker.dart';
import 'package:untitled3/OwnerDashBoard.dart';
import 'package:untitled3/login.dart';
import 'package:untitled3/main.dart';

class SignIn extends StatefulWidget {
  const SignIn({super.key}); // إضافة const ومفتاح widget

  @override
  _SignInPageState createState() => _SignInPageState();
}

class _SignInPageState extends State<SignIn> {
  // Controllers
  final TextEditingController _firstNameController = TextEditingController();
  final TextEditingController _lastNameController = TextEditingController();
  final TextEditingController _dateOfBirthController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();
  final TextEditingController _mobileController = TextEditingController();
  final TextEditingController _roleController = TextEditingController();
  final TextEditingController _statusController = TextEditingController();

  String? selectedRole;

  // Image
  File? _selectedIdImage;
  File? _selected_profile_Image;
  final ImagePicker _picker = ImagePicker();

  void showNotification() {
    notifications.show(
      0,
      'Success'.tr,
      'Sign up successful!'.tr,
      const NotificationDetails(
        android: AndroidNotificationDetails(
          'channel_id',
          'channel_name',
          importance: Importance.max,
          priority: Priority.high,
        ),
      ),
    );
  }


  // Navigate to login
  void _navigateToLogInScreen(BuildContext context) {
    Navigator.push(
      context,
      MaterialPageRoute(
        builder: (context) => Login(),
      ),
    );
  }

  // Pick image from gallery
  Future<void> _pickImageFromGallery() async {
    final XFile? image = await _picker.pickImage(source: ImageSource.gallery);
    if (image != null) {
      setState(() {
        _selectedIdImage = File(image.path);
      });
    }
  }

  // Take photo with camera
  Future<void> _takePhotoWithCamera() async {
    final XFile? image = await _picker.pickImage(source: ImageSource.camera);
    if (image != null) {
      setState(() {
        _selectedIdImage = File(image.path);
      });
    }
  }

  // Show image picker options
  void _showImagePickerOptions(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (BuildContext context) {
        return SafeArea(
          child: Wrap(
            children: [
              ListTile(
                leading: Icon(Icons.photo_library),
                title: Text('Choose from gallery'.tr),
                onTap: () {
                  Navigator.pop(context);
                  _pickImageFromGallery();
                },
              ),
              ListTile(
                leading: Icon(Icons.camera_alt),
                title: Text('Take a photo'.tr),
                onTap: () {
                  Navigator.pop(context);
                  _takePhotoWithCamera();
                },
              ),
              if (_selectedIdImage != null)
                ListTile(
                  leading: Icon(Icons.delete),
                  title: Text('Delete photo'.tr),
                  onTap: () {
                    setState(() {
                      _selectedIdImage = null;
                    });
                    Navigator.pop(context);
                  },
                ),
            ],
          ),
        );
      },
    );
  }

  // Sign up function
  void _signUp() {
    String firstName = _firstNameController.text;
    String password = _passwordController.text;

    print('The photo: ${_selectedIdImage?.path}'.tr);

    if (firstName.isNotEmpty && password.isNotEmpty) {

      showNotification();

      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Sign up successful!".tr)),
      );

      Future.delayed(Duration(seconds: 1), () {
        Get.offAll(() => OwnerDashboardPage());
      });
    } else {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Please fill in all required fields".tr)),
      );
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Sign Up".tr, style: TextStyle(fontWeight: FontWeight.bold)),
        backgroundColor: Colors.brown,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          children: [
            GestureDetector(
              onTap: () => _showImagePickerOptions(context),
              child: Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(60),
                  border: Border.all(color: Colors.brown, width: 2),
                ),
                child: _selectedIdImage == null
                    ? Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.add_a_photo, size: 40, color: Colors.brown),
                    SizedBox(height: 8),
                    Text('Add photo'.tr, style: TextStyle(color: Colors.brown, fontSize: 12)),
                  ],
                )
                    : ClipRRect(
                  borderRadius: BorderRadius.circular(60),
                  child: Image.file(
                    _selectedIdImage!,
                    width: 120,
                    height: 120,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
            SizedBox(height: 20),
            Text('Click to add ID photo'.tr, style: TextStyle(color: Colors.grey)),
            SizedBox(height: 30),

            TextField(controller: _firstNameController, decoration: InputDecoration(labelText: 'First Name'.tr, border: OutlineInputBorder())),
            SizedBox(height: 16),
            TextField(controller: _lastNameController, decoration: InputDecoration(labelText: 'Last Name'.tr, border: OutlineInputBorder())),
            SizedBox(height: 16),
            TextField(controller: _dateOfBirthController, decoration: InputDecoration(labelText: 'Date of Birth'.tr, border: OutlineInputBorder())),
            SizedBox(height: 16),
            TextField(controller: _emailController, decoration: InputDecoration(labelText: 'Email'.tr, border: OutlineInputBorder()), keyboardType: TextInputType.emailAddress),
            SizedBox(height: 16),
            TextField(controller: _passwordController, obscureText: true, decoration: InputDecoration(labelText: 'Password'.tr, border: OutlineInputBorder())),
            SizedBox(height: 16),
            TextField(controller: _mobileController, decoration: InputDecoration(labelText: 'Mobile Number'.tr, border: OutlineInputBorder()), keyboardType: TextInputType.phone),
            SizedBox(height: 16),
            DropdownButtonFormField<String>(
              decoration:  InputDecoration(
                labelText: 'Role'.tr,
                border: OutlineInputBorder(),
              ),
              value: selectedRole,
              items:  [
                DropdownMenuItem(value: 'admin'.tr, child: Text('admin'.tr)),
                DropdownMenuItem(value: 'renter'.tr, child: Text('renter'.tr)),
                DropdownMenuItem(value: 'flat_owner'.tr, child: Text('flat_owner'.tr)),
              ],
              onChanged: (value) {
                setState(() {
                  selectedRole = value!;
                });
              },
              validator: (value) {
                if (value == null) {
                  return 'please select role'.tr;
                }
                return null;
              },
            ),
            SizedBox(height: 16),
            TextField(controller: _statusController, decoration: InputDecoration(labelText: 'Status'.tr, border: OutlineInputBorder())),
            SizedBox(height: 30),

            GestureDetector(
              onTap: () => _showImagePickerOptions(context),
              child: Container(
                width: 120,
                height: 120,
                decoration: BoxDecoration(
                  color: Colors.grey[200],
                  borderRadius: BorderRadius.circular(60),
                  border: Border.all(color: Colors.brown, width: 2),
                ),
                child: _selected_profile_Image == null
                    ? Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.add_a_photo, size: 40, color: Colors.brown),
                    SizedBox(height: 8),
                    Text('Add photo'.tr, style: TextStyle(color: Colors.brown, fontSize: 12)),
                  ],
                )
                    : ClipRRect(
                  borderRadius: BorderRadius.circular(60),
                  child: Image.file(
                    _selected_profile_Image!,
                    width: 120,
                    height: 120,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            ),
            SizedBox(height: 20),
            Text('Click to add profile photo'.tr, style: TextStyle(color: Colors.grey)),
            SizedBox(height: 30),

            ElevatedButton(
              onPressed: _signUp,
              style: ElevatedButton.styleFrom(minimumSize: Size(double.infinity, 50), backgroundColor: Colors.brown),
              child: Text('Sign Up'.tr, style: TextStyle(color: Colors.white, fontSize: 16)),
            ),
            SizedBox(height: 20),
            Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Text("Already have an account?".tr),
                TextButton(
                  onPressed: () => _navigateToLogInScreen(context),
                  child: Text('Log In'.tr, style: TextStyle(color: Colors.brown, fontWeight: FontWeight.bold)),
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
