// [
// {
//   "store_name": "Toy Galaxy",
//   "owner": {
//     "name": "Mr. Robot",
//     "experience": 10
//   },
//   "toys": [
//     {"title": "Race Car", "power": "Battery"},
//     {"title": "Spaceship", "power": "Solar"}
//   ]
// },
// {
//   "store_name": "Toy Galaxy",
//   "owner": {
//     "name": "Mr. Robot",
//     "experience": 10
//   },
//   "toys": [
//     {"title": "Race Car", "power": "Battery"},
//     {"title": "Spaceship", "power": "Solar"}
//   ]
// }
// ]

import 'dart:convert';
import 'dart:developer';

import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;

class Controller extends GetxController {
  String baseUrl = "https://logixadev.com/SarmadFarid/EcomApp/";
  String getAllProducts = "getAllProducts.php";

  List<Testing> products = [];

  @override
  void onInit() {
    getDAta();
    super.onInit();
  }

  Future<void> getDAta() async {
    try {
      final response = await http.post(Uri.parse(baseUrl + getAllProducts));

      if (response.statusCode == 200) {
        final decodedData = jsonDecode(response.body);
        List data = decodedData['data'];
        // print(data[0]['colors']['message']);
        products.addAll(
          data.map((data) {
            return Testing.myData(data);
          }),
        );
      }
    } catch (e) {
      log("$e");
    }
  }
}

class Testing {
  final String name;
  final String id;
  final String offer;
  final String image;
  final String colors;

  Testing({
    required this.id,
    required this.name,
    required this.image,
    required this.offer,
    required this.colors,
  });

  factory Testing.myData(Map<String, dynamic> data) {
    return Testing(
      id: data['id'],
      name: data['name'],
      image: data['image'],
      offer: data['offer'],
      colors: data['colors'],
    );
  }

  // Map<String, dynamic> toMap() {
  //   return {"id": id, "name": name, "image": image, "offer": offer};
  // }
}

class ViewData extends StatefulWidget {
  const ViewData({super.key});

  @override
  State<ViewData> createState() => _ViewDataState();
}

class _ViewDataState extends State<ViewData> {
  @override
  Widget build(BuildContext context) {
    final Controller controller = Get.put(Controller());
    return Scaffold(
      body: Center(
        child: Column(
          mainAxisAlignment: .center,
          children: [
            Expanded(
              child: ListView.builder(
                itemCount: controller.products.length,
                itemBuilder: (context, index) {
                  return ListTile(
                    leading: CircleAvatar(
                      backgroundImage: NetworkImage(
                        controller.products[index].image,
                      ),
                    ),
                    title: Text(controller.products[index].name),
                    // trailing: CircleAvatar(
                    //   child: Text(
                    //     controller.products[index].colors[0]['colorName'] ??
                    //         'No Name',
                    //   ),
                    // ),
                  );
                },
              ),
            ),

            SizedBox(height: 20),
            ElevatedButton(
              onPressed: () {
                setState(() {
                  controller.getDAta();
                });
              },
              child: Text("fetchDAta"),
            ),
          ],
        ),
      ),
    );
  }
}

// class Model {
//   final String storename;
//   final Map<String, dynamic> owner;
//   final List<Map<String, dynamic>> toys;

//   Model({required this.storename, required this.owner, required this.toys});

//   factory Model.myData(Map<String, dynamic> json) {
//     return Model(
//       storename: json['store_name'],
//       owner: json['owner'],
//       toys: json['toys'],
//     );
//   }

//   Map<String, dynamic> toMap() {
//     return {"store_name": storename, "owner": owner, "toys": toys};
//   }
// }

// class Store {
//   String storeName;
//   Owner owner;
//   List<Toys> toys;

//   Store({required this.storeName, required this.owner, required this.toys});

//   static Store fromJson(Map<String, dynamic> json) {
//     return Store(
//       storeName: json['storeName'],
//       owner: Owner.fromJson(json['owner']),
//       toys: (json['toys'] as List).map((e) => Toys.fromJson(e)).toList(),
//     );
//   }
// }

// class Owner {
//   String name = '';
//   int experience = 0;
//   Owner({required this.name, required this.experience});

//   static Owner fromJson(Map<String, dynamic> json) {
//     return Owner(name: json['name'], experience: json['experience']);
//   }
// }

// class Toys {
//   String title;
//   String power;
//   Toys({required this.title, required this.power});

//   static Toys fromJson(Map<String, dynamic> json) {
//     return Toys(title: json['title'], power: json['power']);
//   }
// }
