import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'package:http/http.dart' as http;
import 'dart:convert';

class QuotesApp extends StatefulWidget {
  const QuotesApp({super.key});

  @override
  QuotesAppState createState() => QuotesAppState();
}

class QuotesAppState extends State<QuotesApp> {
  final String baseURL = 'https://jsonguide.technologychannel.org';
  final String quotesEndPoint = '/quotes.json';

  bool isLoading = false;

  List<dynamic> _postData = [];

  Future<void> fetchData() async {
    final response = await http.get(Uri.parse(baseURL + quotesEndPoint));

    if (response.statusCode == 200) {
      setState(() {
        _postData = jsonDecode(response.body);
      });
    } else {
      throw Exception('Failed to load data');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('QUOTE'), backgroundColor: Colors.green),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Expanded(
              child: ListView.builder(
                scrollDirection: Axis.horizontal,
                itemCount: _postData.length,
                itemBuilder: (context, index) {
                  return Container(
                    width: 320,
                    margin: EdgeInsets.only(
                      left: 15,
                      top: 30,
                      bottom: 30,
                      // right: 15,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(15),
                      color: Colors.deepPurple,
                    ),
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 16),
                      child: Column(
                        mainAxisAlignment: .center,
                        children: [
                          Text(
                            maxLines: 5,
                            _postData[index]['text'],
                            style: GoogleFonts.aboreto(
                              fontSize: 32,
                              color: Colors.white,
                            ),
                          ),
                          SizedBox(height: 20),
                          Align(
                            alignment: AlignmentGeometry.centerRight,
                            child: Text(
                              maxLines: 5,
                              _postData[index]['from'],
                              style: GoogleFonts.aclonica(
                                fontSize: 12,
                                color: Colors.white,
                                decoration: TextDecoration.underline,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: fetchData,
        child: const Icon(Icons.refresh),
      ),
    );
  }
}
