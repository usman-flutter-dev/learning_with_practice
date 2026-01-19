// ----------------------------------------------------
// Step 1: The Widget to Hold the Data
// ----------------------------------------------------

import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:flutter_app/rest_api/album_model.dart';
import 'package:http/http.dart' as http;

class AlbumScreen extends StatefulWidget {
  const AlbumScreen({super.key});

  @override
  State<AlbumScreen> createState() => _AlbumScreenState();
}

class _AlbumScreenState extends State<AlbumScreen> {
  // A Future variable to hold the result of the API call.
  // We expect a Future that will eventually complete with a List of AlbumFakeApi objects.
  late Future<List<AlbumFakeApi>> _albumsFuture;

  // The API endpoint URL
  final String apiUrl = "https://jsonplaceholder.typicode.com/photos";

  // The initState method is called only once when the widget is created.
  @override
  void initState() {
    super.initState();
    // Start the data fetching as soon as the screen loads.
    _albumsFuture = fetchAlbums();
  }

  // ----------------------------------------------------
  // Step 2: The Data Fetching Function
  // ----------------------------------------------------

  // This is an asynchronous function because network requests take time.
  Future<List<AlbumFakeApi>> fetchAlbums() async {
    // 1. Make the GET request to the API
    final response = await http.get(Uri.parse(apiUrl));

    // 2. Check the response status
    if (response.statusCode == 200) {
      // Status code 200 means the request was successful.

      // 3. Decode the JSON string body into a Dart object.
      // The API returns a List of Maps (List<dynamic> in Dart).
      final List<dynamic> jsonList = jsonDecode(response.body);

      // 4. Convert the List of Maps into a List of AlbumFakeApi objects.
      List<AlbumFakeApi> albums = jsonList.map((jsonItem) {
        // For each Map in the list, use the factory constructor (fromJson)
        // defined in your model class to create an AlbumFakeApi object.
        return AlbumFakeApi.fromJson(jsonItem);
      }).toList(); // Convert the resulting iterable back to a List

      return albums; // Return the final list of albums.
    } else {
      // If the server did not return a 200 OK response, throw an error.
      // This is important for handling errors in the UI.
      throw Exception(
        'Failed to load albums. Status Code: ${response.statusCode}',
      );
    }
  }

  // ----------------------------------------------------
  // Step 3: The UI Display (Minimalistic & Advanced)
  // ----------------------------------------------------

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('API Data Demo: Albums'),
        // Minimalistic elevated design
        elevation: 4,
      ),
      // FutureBuilder is the key widget for handling asynchronous data.
      // It manages the different states: loading, success, and error.
      body: FutureBuilder<List<AlbumFakeApi>>(
        future: _albumsFuture, // The Future we created in initState
        builder: (context, snapshot) {
          // State 1: Data is still loading
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(
              // Show a circular indicator while waiting for data
              child: CircularProgressIndicator(),
            );
          }
          // State 2: An error occurred
          else if (snapshot.hasError) {
            return Center(
              child: Padding(
                padding: const EdgeInsets.all(16.0),
                // Display the error message
                child: Text(
                  'Error: ${snapshot.error}',
                  textAlign: TextAlign.center,
                  style: const TextStyle(color: Colors.red),
                ),
              ),
            );
          }
          // State 3: Data has successfully loaded
          else if (snapshot.hasData) {
            // Check if the data list is empty
            if (snapshot.data!.isEmpty) {
              return const Center(child: Text('No albums found.'));
            }

            // Display the data in a minimalistic list
            return ListView.builder(
              // The list of albums we received from the API
              itemCount: snapshot.data!.length,
              itemBuilder: (context, index) {
                final album = snapshot.data![index];

                // Use a Card for a clean, elevated look
                return Card(
                  margin: const EdgeInsets.symmetric(
                    horizontal: 10,
                    vertical: 6,
                  ),
                  elevation: 2,
                  child: ListTile(
                    // ------------------------------------------
                    // ✨ UPDATED LEADING WIDGET TO SHOW IMAGE ✨
                    // ------------------------------------------
                    leading: SizedBox(
                      width: 50, // Set a fixed width for the thumbnail
                      height: 50, // Set a fixed height for the thumbnail
                      // Use the Image.network widget with the 'thumbnailUrl'
                      child: Image.network(
                        album.thumbnailUrl ?? '', // Use the thumbnail URL
                        fit: BoxFit.cover, // Ensure the image covers the box
                        // Add a placeholder/error handling for advanced, non-frustrating code:
                        loadingBuilder: (context, child, loadingProgress) {
                          if (loadingProgress == null) return child;
                          // Show a simple progress indicator while loading
                          return Center(
                            child: CircularProgressIndicator(
                              value: loadingProgress.expectedTotalBytes != null
                                  ? loadingProgress.cumulativeBytesLoaded /
                                        loadingProgress.expectedTotalBytes!
                                  : null,
                            ),
                          );
                        },
                        errorBuilder: (context, error, stackTrace) {
                          // Show an error icon if the image fails to load
                          return const Icon(
                            Icons.broken_image,
                            color: Colors.red,
                          );
                        },
                      ),
                    ),

                    // The main title of the album
                    title: Text(
                      album.title ??
                          'No Title', // Use '??' (null-aware operator) for safety
                      style: const TextStyle(
                        fontWeight: FontWeight.w600,
                        fontSize: 16,
                      ),
                    ),

                    // The ID of the user who owns this album
                    subtitle: Text('User ID: ${album.albumId}'),

                    // An optional trailing arrow for a clean look
                    trailing: const Icon(
                      Icons.arrow_forward_ios,
                      size: 14,
                      color: Colors.grey,
                    ),

                    // Add a simple tap functionality
                    onTap: () {
                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(content: Text('Tapped album: ${album.title}')),
                      );
                    },
                  ),
                );
              },
            );
          }
          // Default/Fallback state
          else {
            return const Center(child: Text('Press to fetch data.'));
          }
        },
      ),
    );
  }
}
