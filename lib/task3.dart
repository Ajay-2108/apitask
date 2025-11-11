import 'package:flutter/material.dart';
import 'package:dio/dio.dart';

class Task3 extends StatefulWidget {
  const Task3({super.key});

  @override
  State<Task3> createState() => _Task3State();
}

class _Task3State extends State<Task3> {
  TextEditingController name = TextEditingController();
  TextEditingController id = TextEditingController();

  List<dynamic> movies = [];
  bool isRefresh = false;

  final String baseUrl =
      "https://crudcrud.com/api/b79babce09e549659fb18e2b3a9813fa/movies";

  /// CREATE (POST)
  Future<void> addMovie() async {
    Map<String, dynamic> task = {
      "name": name.text,
    };

    try {
      await Dio().post(baseUrl, data: task);
      name.clear();
      await getMovies();
    } catch (e) {
      debugPrint("Add Error: $e");
    }
  }

  /// READ (GET)
  Future<void> getMovies() async {
    setState(() {
      isRefresh = true;
    });
    try {
      Response response = await Dio().get(baseUrl);
      setState(() {
        movies = response.data;
        isRefresh = false;
      });
    } catch (e) {
      setState(() {
        isRefresh = false;
      });
      debugPrint("Get Error: $e");
    }
  }

  /// UPDATE (PUT)
  Future<void> updateMovie(String movieId, String newName) async {
    Map<String, dynamic> updated = {"name": newName};

    try {
      await Dio().put("$baseUrl/$movieId", data: updated);
      await getMovies();
    } catch (e) {
      debugPrint("Update Error: $e");
    }
  }

  /// DELETE
  Future<void> deleteMovie(String movieId) async {
    try {
      await Dio().delete("$baseUrl/$movieId");
      await getMovies();
    } catch (e) {
      debugPrint("Delete Error: $e");
    }
  }

  @override
  void initState() {
    getMovies();
    super.initState();
  }

  /// DIALOG for updating
  void showUpdateDialog(String movieId, String currentName) {
    TextEditingController updateController =
    TextEditingController(text: currentName);

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text("Update Movie"),
        content: TextField(
          controller: updateController,
          decoration: const InputDecoration(labelText: "New Movie Name"),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
            },
            child: const Text("Cancel"),
          ),
          ElevatedButton(
            onPressed: () {
              updateMovie(movieId, updateController.text);
              Navigator.pop(context);
            },
            child: const Text("Update"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Center(child: Text("Movie Names")),
      ),
      body: RefreshIndicator(
        onRefresh: getMovies,
        child: SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: Column(
            children: [
              const SizedBox(height: 10),
              Padding(
                padding: const EdgeInsets.all(8.0),
                child: TextFormField(
                  controller: name,
                  decoration: const InputDecoration(
                    border: OutlineInputBorder(),
                    labelText: "Enter Movie Name",
                  ),
                ),
              ),
              ElevatedButton(
                onPressed: addMovie,
                child: const Text("Add Movie"),
              ),
              if (isRefresh) const LinearProgressIndicator(),
              ListView.builder(
                shrinkWrap: true,
                physics: const NeverScrollableScrollPhysics(),
                itemCount: movies.length,
                itemBuilder: (context, index) {
                  var movie = movies[index];
                  return Card(
                    child: ListTile(
                      title: Text(movie["name"] ?? "No Name"),
                      subtitle: Text(movie["_id"]),
                      trailing: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          IconButton(
                            onPressed: () => showUpdateDialog(
                              movie["_id"],
                              movie["name"],
                            ),
                            icon: const Icon(Icons.edit),
                          ),
                          IconButton(
                            onPressed: () => deleteMovie(movie["_id"]),
                            icon: const Icon(Icons.delete),
                          ),
                        ],
                      ),
                    ),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
