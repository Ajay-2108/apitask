import 'dart:convert';
import 'package:flutter/material.dart';
import 'package:dio/dio.dart';

class task1 extends StatefulWidget {
  const task1({super.key});

  @override
  State<task1> createState() => _task1State();
}

class _task1State extends State<task1> {

  TextEditingController name = TextEditingController();
  TextEditingController data = TextEditingController();
  TextEditingController color = TextEditingController();
  TextEditingController capacity = TextEditingController();

  List a = [];


  get() async {
    try {
      Response response = await Dio().get("https://api.restful-api.dev/objects");

      setState(() {
        a = response.data;
      });
    } catch (e) {
      print("Error fetching data: $e");
    }
  }

  delete()async {
    Response test = await Dio().delete("https://api.restful-api.dev/objects");
    setState(() {

    });
  }
  edit()async{
    Response exam = await Dio().put('https://api.restful-api.dev/objects',);
    get();
    setState(() {

    });
  }

  void show(List a, p){
    name.text = a[p]['name']??"Error";
    data.text = a[p]['id']?? "Error";

    showDialog(
        context: context,
        builder:(_) => AlertDialog(
          title: Text("Edit content"),
          content: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              TextFormField(
                controller: name,
                decoration: InputDecoration(
                    label: Text("Name"),
                    border: OutlineInputBorder()
                ),
              ),
              SizedBox(height: 13,),
              TextFormField(
                controller: data,
                decoration: InputDecoration(
                    label: Text("ID"),
                    border: OutlineInputBorder()
                ),
              ),
              TextFormField(
                controller: color,
                decoration: InputDecoration(
                    label: Text("Color"),
                    border: OutlineInputBorder()
                ),
              ),
              TextFormField(
                controller: capacity,
                decoration: InputDecoration(
                    label: Text("Capacity"),
                    border: OutlineInputBorder()
                ),
              ),
            ],
          ),
          actions: [
            ElevatedButton(onPressed: (){
              Navigator.pop(context);
            }, child: Text("Cancel")),
            ElevatedButton(onPressed: (){
              Navigator.pop(context);
              edit();
            }, child: Text("Yes"))
          ],
        )
    );
  }

  @override
  void initState() {
    get();
    super.initState();
  }


  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text("API")),
      body: ListView.builder(
        itemCount: a.length,
        itemBuilder: (context, index) {
          var item = a[index];
          var data = item["data"] ?? {};

          return Card(
            margin: const EdgeInsets.all(8),
            child: ListTile(
              title: Text(item["name"] ?? "No name"),
              subtitle: Row(
                children: [
                  Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text("ID: ${item["id"] ?? ""}"),
                        Text("Color: ${data["color"]}"),
                        Text("Capacity: ${data["capacity"]}"),
                    ],
                  ),
                  IconButton(onPressed: (){delete();}, icon: Icon(Icons.delete)),
                  IconButton(onPressed: (){show(a, index);}, icon: Icon(Icons.edit))
                ],
              ),
            ),
          );
        },
      )
    );
  }
}
