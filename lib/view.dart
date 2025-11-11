import 'package:flutter/material.dart';
import 'package:dio/dio.dart';

class view extends StatefulWidget {
  String name;
  String pass;
  int index;
  view({super.key, required this.name, required this.pass, required this.index});

  @override
  State<view> createState() => _viewState();
}

class _viewState extends State<view> {

  delete() async {
    Map<String, dynamic> o ={
      "completed":true
    };
    Response data = await Dio().patch("https://loginauth-aece0-default-rtdb.firebaseio.com/firebase/${widget.index}.json",
    data: o);
    Navigator.pop(context, 'reload');
    setState(() {

    });
  }

    @override
    Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Text(widget.name),
          Text(widget.pass),
          ElevatedButton(onPressed: delete, child: Text("Completed"))
        ],
      ),
    );
  }
}
