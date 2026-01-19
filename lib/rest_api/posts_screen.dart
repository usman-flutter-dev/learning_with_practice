import 'package:flutter/material.dart';
import 'package:flutter_app/rest_api/posts_constroller.dart';
import 'package:flutter_app/rest_api/posts_model.dart';
import 'package:get/get.dart';
import 'package:google_fonts/google_fonts.dart';

class PostsScreen extends StatelessWidget {
  const PostsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final controller = Get.put(PostsConstroller());
    return Scaffold(
      appBar: AppBar(
        title: Text(
          "Posts Fake Api",
          style: GoogleFonts.poppins(color: Colors.white),
        ),
        centerTitle: true,
        backgroundColor: Colors.green,
      ),
      // body Below
      body: FutureBuilder(
        // Future Builder
        future: controller.postsList,
        builder: (context, AsyncSnapshot<List<PostsModel>> snapshot) {
          // 1st check
          if (snapshot.connectionState == ConnectionState.waiting) {
            return Center(child: CircularProgressIndicator());
          }
          // 2nd check
          else if (snapshot.hasError) {
            return Center(
              child: Text(
                // Safely displays the captured exception
                "Error: ${snapshot.error}",
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.red,
                  fontWeight: FontWeight.bold,
                ),
              ),
            );
          }
          // 3rd check
          else if (snapshot.hasData) {
            List<PostsModel> posts = snapshot.data!;
            return ListView.builder(
              itemCount: posts.length,
              itemBuilder: (context, index) {
                final post = posts[index];
                return Card(
                  margin: EdgeInsets.only(left: 16, right: 16, top: 10),
                  elevation: 2,
                  child: ListTile(
                    // leading: Text("${post.id}", style: TextStyle(fontSize: 16)),
                    leading: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(30),
                        border: Border.all(color: Colors.green, width: 2),
                      ),
                      child: controller.leadingImage
                          ? Image.network(post.url.toString())
                          : Icon(Icons.person, size: 20),
                    ),
                    title: Text(post.title ?? "No Title"),
                    subtitle: Text(post.userId.toString()),
                  ),
                );
              },
            );
          }
          // final check
          else {
            return Center(
              child: Text(
                "No Data Found!",
                textAlign: TextAlign.center,
                style: const TextStyle(
                  color: Colors.red,
                  fontWeight: FontWeight.bold,
                ),
              ),
            );
          }
        },
      ),
    );
  }
}
