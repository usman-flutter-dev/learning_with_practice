import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class Signup extends StatefulWidget {
  const Signup({super.key});

  @override
  State<Signup> createState() => _SignupState();
}

class _SignupState extends State<Signup> {
  // Below are Used by Dev. Only

  final nameController = TextEditingController();
  final emailController = TextEditingController();
  final passwordController = TextEditingController();
  final fKey = GlobalKey<FormState>();
  bool obsecurePassword = true;
  bool isloading = false;

  // Above are Used by Dev. Only

  // Async Function
  Future registerSignUp() async {
    setState(() {
      isloading = true;
    });
    try {
      // print("1");
      final response = await http.post(
        Uri.parse("https://logixadev.com/SarmadFarid/EcomApp/register.php"),
        body: {
          "name": nameController.text.trim(),
          "email": emailController.text.trim(),
          "password": passwordController.text.trim(),
        },
      );
      // print("2");
      // print(response.body);
      if (response.statusCode == 200) {
        setState(() {
          isloading = false;
        });

        final result = jsonDecode(response.body);

        if (result['Success'] == "true") {
          setState(() {
            isloading = false;
          });
          showInfo(result['message']);
        } else {
          showInfo(result['message']);
          setState(() {
            isloading = false;
          });
        }
      }
    } catch (e) {
      // print("Error: $e");
      setState(() {
        isloading = false;
      });
    }
  }

  // Snackbar
  void showInfo(String message) {
    ScaffoldMessenger.of(
      context,
    ).showSnackBar(SnackBar(content: Text(message)));
  }
  // SnackBar Ends

  @override
  void dispose() {
    super.dispose();
    nameController.dispose();
    emailController.dispose();
    passwordController.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Form(
        key: fKey,
        child: SingleChildScrollView(
          child: Padding(
            padding: const EdgeInsets.only(
              top: 200,
              right: 15,
              left: 15,
              bottom: 10,
            ),
            child: Column(
              mainAxisAlignment: .center,
              crossAxisAlignment: .center,
              children: [
                Text(
                  "Create Account",
                  style: TextStyle(fontSize: 28, fontWeight: FontWeight.normal),
                ),
                SizedBox(height: 60),
                // Name
                Text("Name"),
                TextFormField(
                  controller: nameController,
                  // initialValue: "Sarah Miller",
                  decoration: InputDecoration(border: OutlineInputBorder()),
                  validator: (value) {
                    if (value!.isNotEmpty) {
                      return null;
                    }
                    return "Give Name";
                  },
                ),
                SizedBox(height: 10),
                // Email
                Text("Email Address"),
                TextFormField(
                  controller: emailController,
                  // initialValue: "mail@mail.com",
                  decoration: InputDecoration(border: OutlineInputBorder()),
                  validator: (value) {
                    if (value!.contains("@") && value.isNotEmpty) {
                      return null;
                    }
                    return "Email must has '@' and Cant be Empty.";
                  },
                ),
                SizedBox(height: 10),
                // Password
                Text("Password"),
                TextFormField(
                  controller: passwordController,
                  // initialValue: "A-Z, 0-9, &!@#%^&*",
                  decoration: InputDecoration(border: OutlineInputBorder()),
                  obscureText: obsecurePassword,
                  obscuringCharacter: "*",

                  validator: (value) {
                    if (value!.length < 8 && value.isEmpty) {
                      return "Must Be Greater than 8 characters";
                    }
                    return null;
                  },
                ),
                SizedBox(height: 20),
                ElevatedButton(
                  style: ButtonStyle(),
                  onPressed: () {
                    if (fKey.currentState!.validate()) {
                      // print("Form is valid");
                      // print(emailController.text);
                      // print(nameController.text);
                      // print(passwordController.text);
                      registerSignUp();
                    } else {
                      // print("Invalid Form");
                    }
                  },
                  child: isloading
                      ? CircularProgressIndicator()
                      : Text("Create Account"),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
