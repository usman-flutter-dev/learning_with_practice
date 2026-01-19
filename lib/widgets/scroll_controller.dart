// Video Lecture Sir Ishaq # 19

import 'package:flutter/material.dart';

class MyScrollController extends StatefulWidget {
  const MyScrollController({super.key});

  @override
  State<MyScrollController> createState() => _MyScrollControllerState();
}

class _MyScrollControllerState extends State<MyScrollController> {
  List<JobModel> data = [];
  int? editIndex;
  final textController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: () => FocusScope.of(context).unfocus(),
      child: Scaffold(
        backgroundColor: Colors.white,
        appBar: AppBar(title: Text('CRUD'), backgroundColor: Colors.green),
        body: Center(
          child: Padding(
            padding: const EdgeInsets.only(left: 16, right: 16),
            child: Column(
              children: [
                TextField(
                  controller: textController,
                  decoration: InputDecoration(hintText: 'Add Text Here'),
                ),
                ElevatedButton(
                  onPressed: () {
                    setState(() {
                      if (editIndex == null) {
                        data.add(JobModel(textController.text.trim()));
                      } else {
                        var existingText = data[editIndex!];
                        existingText.text = textController.text;
                        setState(() {
                          data[editIndex!] = existingText;
                          editIndex = null;
                        });
                      }
                      textController.clear();
                    });
                  },
                  child: Text('${editIndex == null ? 'Add' : 'Update'} Text'),
                ),

                SizedBox(height: 20),
                Expanded(
                  child: data.isEmpty
                      ? Center(child: Text('No Data'))
                      : ListView.builder(
                          itemCount: data.length,
                          itemBuilder: (context, index) {
                            return ListTile(
                              title: Text(data[index].text),
                              trailing: Column(
                                children: [
                                  GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        data.removeAt(index);
                                      });
                                    },
                                    child: Icon(
                                      Icons.delete,
                                      color: Colors.red,
                                    ),
                                  ),
                                  // EDIT BELOW
                                  GestureDetector(
                                    onTap: () {
                                      setState(() {
                                        textController.text = data[index].text;
                                        editIndex = index;
                                      });
                                    },
                                    child: Icon(Icons.edit),
                                  ),
                                ],
                              ),
                            );
                          },
                        ),
                ),
              ],
            ),
          ),
        ),
        floatingActionButton: FloatingActionButton(
          backgroundColor: Colors.green,
          onPressed: () {
            setState(() {
              data.clear();
            });
          },
          child: Icon(Icons.refresh, color: Colors.white),
        ),
      ),
    );
  }
}

class JobModel {
  String text;
  JobModel(this.text);
}
