import 'dart:convert';

import 'package:dio/dio.dart';
import 'package:task/addscreen.dart';
import 'package:flutter/material.dart';
import 'package:http/http.dart'as http;

class firebase extends StatefulWidget {
  int index;
   firebase({super.key, required this.index});

  @override
  State<firebase> createState() => _firebaseState();
}

class _firebaseState extends State<firebase> {

  TextEditingController photo = TextEditingController();
  TextEditingController pass = TextEditingController();

   List a = [];

   get() async{
     try
         {
           var res = await http.get(Uri.parse('https://weather-ef3bd-default-rtdb.firebaseio.com/crud.json'));
           a = jsonDecode(res.body);
           setState(() {

           });
         }catch(e) {
       print(e);
     }
   }

   delete()async {
     Response test = await Dio().delete("https://weather-ef3bd-default-rtdb.firebaseio.com/crud.json");
     setState(() {

     });
   }
   edit()async{
     Response exam = await Dio().put('https://weather-ef3bd-default-rtdb.firebaseio.com/crud.json',);
     get();
     setState(() {

     });
   }

   void show(List a, p){
     photo.text = a[p]['name']??"Error";
     pass.text = a[p]['pass']?? "Error";

     showDialog(
         context: context,
         builder:(_) => AlertDialog(
           title: Text("Edit content"),
           content: Column(
             mainAxisSize: MainAxisSize.min,
             children: [
               TextFormField(
                 controller: photo,
                 decoration: InputDecoration(
                   label: Text("Name"),
                   border: OutlineInputBorder()
                 ),
               ),
               SizedBox(height: 13,),
               TextFormField(
                 controller: pass,
                 decoration: InputDecoration(
                   label: Text("Pass"),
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
      body: Column(
        children: [
          ElevatedButton(onPressed: (){
            Navigator.push(context,MaterialPageRoute(builder: (context)=>
                Addsc(index: a.length,)));

          }, child: Text("Add")),

          Container(
            height: 200,
            width: 200,
            child: a.isNotEmpty?ListView.builder(
                itemCount: a.length,
                itemBuilder: (BuildContext,index)
                {
                  return Card(
                    child: Row(
                      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                      children: [
                        Column(
                          children: [
                            Text(a[index]['name'] ?? 'Error'),
                            Text(a[index]['pass']?? 'Error')
                            
                          ],
                        ),
                        IconButton(onPressed: (){delete();}, icon: Icon(Icons.delete)),
                        IconButton(onPressed: (){show(a, index);}, icon: Icon(Icons.edit))
                      ],
                    ),
                  );
                }
            ):Text("No data found")
          ),
        ],
      ),
    );
  }
}
