import 'package:flutter/material.dart';
import 'package:dio/dio.dart';

class Add extends StatefulWidget {
  const Add({super.key});

  @override
  State<Add> createState() => _AddState();
}

class _AddState extends State<Add> {
  String selectedRole = 'Admin';
  String selectedOption = 'True';

  List<String> roleList = ["Admin", "Employee", "Student"];

  @override
  void initState() {
    super.initState();
    fetchDropdownData();
  }
  Future<void> fetchDropdownData() async {
    try {
      Response response = await Dio().get("http://92.205.109.210:8031/Test/GetUserType");

      if (response.statusCode == 200 && response.data is List) {
        setState(() {
          roleList = List<String>.from(response.data);
          if (roleList.isNotEmpty) {
            selectedRole = roleList.first;
          }
        });
      } else {
        print("Unexpected API response: ${response.data}");
      }
    } catch (e) {
      print("Error fetching dropdown data: $e");
    }
  }
  Future<void> insertData() async {
    try {
      var body = {
        "UserType": selectedRole,
        "IsActive": selectedOption,
      };

      Response response = await Dio().post("http://92.205.109.210:8031/Test/InsertTestDtls",
        data: body);

      if (response.statusCode == 200) {
        ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text("Data added successfully!")),);
        print("Response: ${response.data}");
      } else {
        print("Unexpected response: ${response.statusCode}");
      }
    } catch (e) {
      print("Error inserting data: $e");
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: Column(
        children: [
          Center(
            child: DropdownButton<String>(
              value: selectedRole,
              icon: Icon(Icons.arrow_drop_down),
              elevation: 16,
              style: TextStyle(color: Colors.black, fontSize: 18),
              underline: Container(height: 2, color: Colors.blue),
              onChanged: (String? newValue) {
                setState(() {
                  selectedRole = newValue!;
                });
              },
              items: roleList.map<DropdownMenuItem<String>>((String value) {
                return DropdownMenuItem<String>(
                  value: value,
                  child: Text(value),
                );
              }).toList(),
            ),
          ),
          SizedBox(height: 20),
          Column(
            children: [
              RadioListTile<String>(
                title: Text('True'),
                value: '1',
                groupValue: selectedOption,
                onChanged: (value) {
                  setState(() {
                    selectedOption = value!;
                  });
                },
              ),
              RadioListTile<String>(
                title: Text('False'),
                value: '0',
                groupValue: selectedOption,
                onChanged: (value) {
                  setState(() {
                    selectedOption = value!;
                  });
                },
              ),
            ],
          ),
          SizedBox(height: 20),
          ElevatedButton(
            onPressed: insertData,
            child: Text("Add"),
          ),
          SizedBox(height: 20),
          Text("User Type: $selectedRole"),
          Text("Is Student: $selectedOption"),
        ],
      ),
    );
  }
}
