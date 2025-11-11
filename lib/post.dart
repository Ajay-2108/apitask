import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:http/http.dart' as http;

class Post extends StatefulWidget {
  const Post({super.key});

  @override
  State<Post> createState() => _PostState();
}

class _PostState extends State<Post> {
  List<dynamic> task = [];

  TextEditingController id = TextEditingController();
  TextEditingController title = TextEditingController();
  TextEditingController completed = TextEditingController();

  Future<void> add() async {
    try {
      var read = await http.get(
        Uri.parse("https://jsonplaceholder.typicode.com/todos"),
      );
      if (read.statusCode == 200) {
        var meta = jsonDecode(read.body);
        task = meta;
        setState(() {});
      }
    } catch (e) {
      throw Exception(e);
    }
  }
  Future<void> connect() async {
    try {
      var code = await http.post(
        Uri.parse("https://jsonplaceholder.typicode.com/todos"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "id": int.tryParse(id.text) ?? 0,
          "title": title.text,
          "completed": completed.text.toLowerCase() == 'true',
        }),
      );

      if (code.statusCode == 201) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Added Successfully!")),
        );
        add();
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Failed to add")),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error: $e")),
      );
    }

    id.clear();
    title.clear();
    completed.clear();
  }
  Future<void> delete(String todoId) async {
    try {
      var response = await http.delete(
        Uri.parse("https://jsonplaceholder.typicode.com/todos/$todoId"),

      );
      print(todoId);

      if (response.statusCode == 200) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Deleted Successfully!")),
        );
        add();
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Failed to delete")),
        );
      }
    } catch (a) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text("Error: $a")));
    }
  }
  Future<void> name(String out) async {
    try {
      var bulid = await http.put(
        Uri.parse("https://jsonplaceholder.typicode.com/todos/30$out"),
        headers: {"Content-Type": "application/json"},
        body: jsonEncode({
          "id": int.tryParse(id.text) ?? 0,
          "title": title.text,
          "completed": completed.text.toLowerCase() == 'true',
        }),
      );

      if (bulid.statusCode == 200) {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Updated Successfully!")),
        );
        add();
      } else {
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text("Failed to update")),
        );
      }
    } catch (e) {
      ScaffoldMessenger.of(context)
          .showSnackBar(SnackBar(content: Text("Error: $e")));
    }
  }
  void initState() {
    super.initState();
    add();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Column(
          children: [
            Padding(
              padding:  EdgeInsets.all(8.0),
              child: TextFormField(
                controller: id,
                decoration:  InputDecoration(
                  prefixIcon: Icon(Icons.numbers),
                  hintText: "Enter ID",
                  border: OutlineInputBorder(),
                ),
              ),
            ),
            Padding(
              padding:  EdgeInsets.all(8.0),
              child: TextFormField(
                controller: title,
                decoration:  InputDecoration(
                  prefixIcon: Icon(Icons.title),
                  hintText: "Enter Title",
                  border: OutlineInputBorder(),
                ),
              ),
            ),
            Padding(
              padding:  EdgeInsets.all(8.0),
              child: TextFormField(
                controller: completed,
                decoration: InputDecoration(
                  prefixIcon: Icon(Icons.done_all),
                  hintText: "Enter Completed",
                  border: OutlineInputBorder(),
                ),
              ),
            ),
            ElevatedButton(
              onPressed: connect,
              child:  Text("Add"),
            ),
            SizedBox(height: 20),
            Text("Fetched Data:", style: TextStyle(fontWeight: FontWeight.bold)),
            ListView.builder(
              shrinkWrap: true,
              itemCount: task.length,
              itemBuilder: (context, index) {
                var item = task[index];
                return ListTile(
                  title: Text(item["title"] ?? "",style: TextStyle(color: Colors.blue),),
                  subtitle: Text("Completed: ${item["completed"]}"),
                  trailing: IconButton(
                    icon:  Icon(Icons.delete, color: Colors.blueGrey),
                    onPressed: () => delete(item["id"].toString()),
                  ),
                );
              },
            )
          ],
        ),
      ),
    );
  }
}