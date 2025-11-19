import 'package:flutter/material.dart';
import 'package:shared_preferences/shared_preferences.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return const MaterialApp(
      debugShowCheckedModeBanner: false,
      home: MyTodoApp(),
    );
  }
}

class MyTodoApp extends StatefulWidget {
  const MyTodoApp({super.key});

  @override
  State<MyTodoApp> createState() => _MyTodoAppState();
}

class _MyTodoAppState extends State<MyTodoApp> {
  TextEditingController textCont = TextEditingController();
  List<String> list = [];

  @override
  void initState() {
    super.initState();
    getdata();
  }

  Future<void> getdata() async {
    var data = await SharedPreferences.getInstance();
    var storedList = data.getStringList('my_todo_data');
    if (storedList != null) {
      setState(() {
        list = storedList;
      });
    }
  }

  Future<void> save_data() async {
    var data = await SharedPreferences.getInstance();
    data.setStringList('my_todo_data', list);
  }

  void add_item() {
    String text = textCont.text.trim();
    if (text.isNotEmpty) {
      setState(() {
        list.add(text);
        textCont.clear();
      });
      save_data();
    }
  }

  void delete_item(int index) {
    setState(() {
      list.removeAt(index);
    });
    save_data();
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("My ToDo App"),
        backgroundColor: Colors.purple,
        centerTitle: true,
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(16.0),
            child: Row(
              children: [
                Expanded(
                  child: TextField(
                    controller: textCont,
                    decoration: const InputDecoration(
                      labelText: 'Write Todo',
                      border: OutlineInputBorder(),
                    ),
                  ),
                ),
                const SizedBox(width: 10),
                ElevatedButton(
                  onPressed: add_item,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: Colors.purple,
                  ),
                  child: const Text('Add',style: TextStyle(color: Colors.white),),
                ),
              ],
            ),
          ),
          Expanded(
            child: list.isEmpty
                ? const Center(
              child: Text(
                'No items',
                style: TextStyle(fontSize: 18),
              ),
            )
                : ListView.builder(
              itemCount: list.length,
              itemBuilder: (context, index) {
                return Card(
                  margin: const EdgeInsets.symmetric(
                      horizontal: 10, vertical: 5),
                  child: ListTile(
                    title: Text(list[index]),
                    trailing: IconButton(
                      icon:
                      const Icon(Icons.delete, color: Colors.red),
                      onPressed: () => delete_item(index),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
