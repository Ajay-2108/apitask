import 'package:flutter/material.dart';
import 'package:dio/dio.dart';

class Task2 extends StatefulWidget {
  final int index; // object ID to update
  const Task2({super.key, required this.index});

  @override
  State<Task2> createState() => _Task2State();
}

class _Task2State extends State<Task2> {
  Map<String, dynamic>? item;
  bool loading = false;

  // Controllers for editing
  final TextEditingController nameController = TextEditingController();
  final TextEditingController colorController = TextEditingController();
  final TextEditingController capacityController = TextEditingController();

  /// ✅ Fetch existing object (GET)
  Future<void> fetchData() async {
    setState(() => loading = true);
    try {
      Response response = await Dio().get(
        "https://api.restful-api.dev/objects/${widget.index}",
      );
      setState(() {
        item = response.data;
        // Pre-fill text fields
        nameController.text = item?["name"] ?? "";
        colorController.text = item?["data"]?["color"] ?? "";
        capacityController.text = item?["data"]?["capacity"] ?? "";
      });
    } catch (e) {
      print("❌ GET error: $e");
    } finally {
      setState(() => loading = false);
    }
  }

  /// ✅ PUT method — updates the object
  Future<void> updateData() async {
    if (item == null) {
      print("No object loaded yet.");
      return;
    }

    try {
      Map<String, dynamic> updatedData = {
        "name": nameController.text,
        "data": {
          "color": colorController.text,
          "capacity": capacityController.text,
        },
      };

      Response response = await Dio().put(
        "https://api.restful-api.dev/objects/${widget.index}",
        data: updatedData,
      );

      print("✅ PUT successful: ${response.data}");

      setState(() {
        item = response.data;
      });

      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("✅ Object updated successfully")),
      );
    } catch (e) {
      print("❌ PUT error: $e");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("❌ Error updating: $e")),
      );
    }
  }

  @override
  void initState() {
    super.initState();
    fetchData();
  }

  @override
  void dispose() {
    // Dispose controllers when done
    nameController.dispose();
    colorController.dispose();
    capacityController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Edit Object (PUT Example)")),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text("ID: ${item!["id"]}",
                  style: const TextStyle(fontSize: 16)),
              const SizedBox(height: 20),

              // ✅ Editable fields
              TextFormField(
                controller: nameController,
                decoration: const InputDecoration(
                  labelText: "Name",
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),

              TextFormField(
                controller: colorController,
                decoration: const InputDecoration(
                  labelText: "Color",
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 12),

              TextFormField(
                controller: capacityController,
                decoration: const InputDecoration(
                  labelText: "Capacity",
                  border: OutlineInputBorder(),
                ),
              ),
              const SizedBox(height: 24),

              ElevatedButton.icon(
                onPressed: updateData,
                icon: const Icon(Icons.save),
                label: const Text("Save Changes (PUT)"),
                style: ElevatedButton.styleFrom(
                  minimumSize: const Size(double.infinity, 50),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
