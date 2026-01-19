import 'package:flutter/material.dart';

class About extends StatelessWidget {
  final String? title;
  const About({super.key, this.title});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.green,
        centerTitle: true,
        // leading: Icon(),
        title: Text(title ?? 'About', style: TextStyle(color: Colors.white)),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          children: [
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context, "ABOUT => HOME");
              },
              child: Text("About => Home"),
            ),
          ],
        ),
      ),
    );
  }
}
