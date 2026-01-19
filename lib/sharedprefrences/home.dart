import 'package:flutter/material.dart';
import 'package:flutter_app/sharedprefrences/login.dart';
import 'package:flutter_app/sharedprefrences/sp_helper_class.dart';
import 'package:get/get.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.lightGreen,
      appBar: AppBar(title: Text("Home"), centerTitle: true),
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          children: [Icon(Icons.home, size: 80, color: Colors.white)],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        child: Icon(Icons.logout),
        onPressed: () async {
          // after successful login validation
          await Prefs.logout();
          Get.offAll(() => LoginScreen());
        },
      ),
    );
  }
}
