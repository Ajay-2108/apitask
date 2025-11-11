import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'package:task/firebase.dart';


class Addsc extends StatefulWidget {
  int index;
   Addsc({super.key,required this.index});

  @override
  State<Addsc> createState() => _AddscState();
}

class _AddscState extends State<Addsc> {



  TextEditingController photo = TextEditingController();
  TextEditingController pass = TextEditingController();



  add() async
  {
    Map<String,dynamic> data = {
      "name": photo.text,
      "pass": pass.text,
    };

    Response response = await Dio().patch("https://weather-ef3bd-default-rtdb.firebaseio.com/crud/${widget.index}.json"
        ,data: data
    );
    setState(() {

    });
  }



  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextFormField(
              controller: photo,
              decoration: InputDecoration(
                  border: OutlineInputBorder()
              ),
            ),
          ),
          Padding(
            padding: const EdgeInsets.all(8.0),
            child: TextFormField(
              controller: pass,
              decoration: InputDecoration(
                  border: OutlineInputBorder()
              ),
            ),
          ),
          ElevatedButton(onPressed: (){
            add();
            Navigator.push(context, MaterialPageRoute(builder: (context)=>firebase(index: 0)));
            }, child: Text("add")),
        ],
      ),
    );
  }
}
