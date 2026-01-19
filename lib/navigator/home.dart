import 'package:flutter/material.dart';
import 'package:flutter_app/navigator/about.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  String? getDatafromAbout;
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.deepPurple,
        centerTitle: true,
        title: Text(
          getDatafromAbout ?? 'Home',
          style: TextStyle(color: Colors.white),
        ),
      ),
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          children: [
            Text(getDatafromAbout ?? 'No Data From About'),

            //
            ElevatedButton(
              onPressed: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) => About(title: 'HOME => ABOUT'),
                  ),
                ).then((value) {
                  setState(() {
                    getDatafromAbout = value;
                  });
                  // print(value);
                });
              },
              child: Text("Home => About"),
            ),
          ],
        ),
      ),
    );
  }
}
