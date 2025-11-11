import 'package:flutter/material.dart';
import 'package:dio/dio.dart';

class api extends StatefulWidget {
  int index;
   api({super.key, required this.index});

  @override
  State<api> createState() => _apiState();
}

class _apiState extends State<api> {

  TextEditingController name = TextEditingController();
  TextEditingController pass = TextEditingController();
  
  add()async{
    Map<String, dynamic> task ={
      "name": name.text,
      "pass": pass.text,
      "completed":false
    };
    Response main = await Dio().patch("https://loginauth-aece0-default-rtdb.firebaseio.com/firebase/${widget.index}.json",
    data: task
    );

    Navigator.pop(context,'reload');

    setState(() {
      
    });
  }
  
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Image Link to Image"),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextFormField(
              controller: name,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                label: Text("Image Name"),
                prefixIcon: Icon(Icons.image)
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextFormField(
              controller: pass,
              decoration: InputDecoration(
                border: OutlineInputBorder(),
                label: Text("Description"),
                prefixIcon: Icon(Icons.description)
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: ElevatedButton(onPressed: (){
              add();
            }, child: Text("Add")),
          )
        ],
      ),
    );
  }
}
