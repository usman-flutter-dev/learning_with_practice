import 'package:flutter/material.dart';
import 'package:flutter_app/sharedprefrences/home.dart';
import 'package:flutter_app/sharedprefrences/sp_helper_class.dart';
import 'package:get/get.dart';

class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.lightGreen,
      appBar: AppBar(title: Text("Login"), centerTitle: true),
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          children: [Icon(Icons.login, size: 80, color: Colors.white)],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.add),
        onPressed: () async {
          // after successful login validation
          await Prefs.setLogin(true);
          Get.offAll(() => HomeScreen());
        },
      ),
    );
  }
}
