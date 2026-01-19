import 'dart:convert';
import 'package:flutter_app/rest_api/posts_model.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class PostsConstroller extends GetxController {
  @override
  void onInit() {
    super.onInit();
    postsList = getDataFromApi();
  }

  // Storing the API endpoint in a final variable
  // final String apiURL = "https://jsonplaceholder.typicode.com/posts";
  final String apiURL = "https://jsonplaceholder.typicode.com/photos";

  final leadingImage = false;

  // List to store the Data that would come from the API
  late Future<List<PostsModel>> postsList;

  // Here Creating a function that is Future
  // and would hit the API to get the Data
  Future<List<PostsModel>> getDataFromApi() async {
    final response = await http.get(Uri.parse(apiURL));
    // Decode the Data to Display on the Screen
    final List<dynamic> data = jsonDecode(response.body);

    // Checking the status of API response
    if (response.statusCode == 200) {
      // Map
      return data.map(
        // Anonymous Function
        (items) {
          // returning factory constructor
          return PostsModel.fromJson(items);
        },
        //
      ).toList();
    } else {
      throw Exception("Error Code is: ${response.statusCode}");
    }
  }
}
