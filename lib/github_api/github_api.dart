import 'dart:convert';

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:http/http.dart' as http;

class ApiHome extends StatefulWidget {
  const ApiHome({super.key});

  @override
  State<ApiHome> createState() => _ApiHomeState();
}

class _ApiHomeState extends State<ApiHome> {
  final String url = 'https://api.github.com/users/usman-flutter-dev';

  String? nameFromApi;
  String? bioFromApi;
  String? apiImage;
  bool isLoading = false;

  // Api Function
  void callApi() async {
    try {
      setState(() {
        isLoading = true;
      });
      var response = await http.get(Uri.parse(url));
      var resToStr = jsonDecode(response.body);
      setState(() {
        nameFromApi = resToStr['name'];
        bioFromApi = resToStr['bio'];
        apiImage = resToStr['avatar_url'];
      });
    } catch (e) {
      if (kDebugMode) {
        print(e);
      }
    } finally {
      setState(() {
        isLoading = false;
      });
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(
          'GitHub API Data',
          style: GoogleFonts.poppins(
            color: Colors.white,
            fontSize: 24,
            fontWeight: FontWeight.w600,
          ),
        ),
        centerTitle: true,
        backgroundColor: Colors.deepPurple,
      ),
      body: Center(
        child: (isLoading)
            ? Text(
                'Getting Data From GitHub Profile Api',
                style: TextStyle(
                  color: Colors.black,
                  fontSize: 14,
                  fontWeight: FontWeight.w400,
                ),
              )
            : Column(
                mainAxisAlignment: .center,
                children: [
                  if (apiImage != null)
                    CircleAvatar(
                      radius: 50,
                      backgroundImage: NetworkImage(apiImage!),
                    ),
                  SizedBox(height: 10),

                  if (nameFromApi != null)
                    Text(
                      nameFromApi!,
                      style: GoogleFonts.poppins(
                        color: Colors.deepPurple,
                        fontSize: 22,
                        fontWeight: FontWeight.w900,
                      ),
                    ),
                  if (bioFromApi != null)
                    Text(
                      maxLines: 2,
                      bioFromApi!,
                      style: GoogleFonts.poppins(
                        color: Colors.grey.shade500,
                        fontSize: 14,
                      ),
                    ),
                  SizedBox(height: 30),
                  ElevatedButton(
                    onPressed: () {
                      callApi();
                    },
                    child: Text(
                      'Fetch Data Button',
                      style: GoogleFonts.poppins(
                        color: Colors.deepPurple,
                        fontSize: 14,
                        fontWeight: FontWeight.w600,
                      ),
                    ),
                  ),
                ],
              ),
      ),
    );
  }
}
