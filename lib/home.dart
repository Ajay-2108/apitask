import 'package:flutter/material.dart';
import 'package:dio/dio.dart';
import 'package:task/api.dart';
import 'package:task/view.dart';

class home extends StatefulWidget {
  const home({super.key});

  @override
  State<home> createState() => _homeState();
}

class _homeState extends State<home> {

  List car =[];
  bool isRefresh = false;
  bool isError = false;

  Future<void> get() async {
    setState(() {
      isRefresh =true;
    });
    try {
      Response response = await Dio().get(
          "https://loginauth-aece0-default-rtdb.firebaseio.com/firebase.json");
      car = response.data;
      isRefresh = false;
      isError =false;
      setState(() {

      });
    }catch(e){
      isRefresh =false;
      isError = true;
      setState(() {

      });
      print(e);
    }
  }

  @override
  void initState() {
    super.initState();
    get();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text("Home"),
      ),
      body: RefreshIndicator(
        onRefresh: ()async{
          get();
        },
        child: isRefresh? LinearProgressIndicator(): isError?
            Text("Incorrect URL"):
        Column(
          children: [
            ElevatedButton(onPressed: (){
              Navigator.push(context, MaterialPageRoute(builder: (context)=>
                  api(index: car.length))).then((value){
                    if(value=='reload'){
                      get();
                    }
              });
            }, child: Text("Need to Add")),
            Expanded(
                child:  ListView.builder(
                  itemCount: car.length,
                  itemBuilder: (context, index) {
                    return (!car[index]['completed'])&&car[index] is Map ?
                      Card(
                      child: ListTile(
                        onTap: (){
                          Navigator.push(context, MaterialPageRoute(builder: (context)=>view(
                            name: car[index]['name'],
                            pass: car[index]['pass'],
                            index: index,
                          ))).then((value){
                            if(value=='reload'){
                              get();
                            }
                          });
                        },
                        title: Text(car[index]['name']),
                        subtitle: Text(car[index]['pass']),
                      ),
                    ):SizedBox();
                  },
                ),
            ),
          ],
        ),
      ),
    );
  }
}
