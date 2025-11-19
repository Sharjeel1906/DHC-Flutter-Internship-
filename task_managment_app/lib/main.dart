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
  List<bool> done = [];

  @override
  void initState() {
    super.initState();
    getdata();
  }

  Future<void> getdata() async {
    var data = await SharedPreferences.getInstance();
    var savedList = data.getStringList('list');
    var savedDone = data.getStringList('done');
    if (savedList != null && savedDone != null) {
      setState(() {
        list = savedList;
        done = savedDone.map((e) => e == 'true').toList();
      });
    }
  }

  Future<void> save_data() async {
    var data = await SharedPreferences.getInstance();
    data.setStringList('list', list);
    data.setStringList('done', done.map((e) => e.toString()).toList());
  }

  void add_item() {
    String text = textCont.text.trim();
    if (text.isNotEmpty) {
      setState(() {
        list.add(text);
        done.add(false);
        textCont.clear();
      });
      save_data();
    }
  }

  void delete_item(int index) {
    setState(() {
      list.removeAt(index);
      done.removeAt(index);
    });
    save_data();
  }

  void change_done(int index) {
    setState(() {
      done[index] = !done[index];
    });
    save_data();
  }

  void show_add() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Add Task'),
        content: TextField(
          controller: textCont,
          decoration: const InputDecoration(
            labelText: 'Enter Task',
            border: OutlineInputBorder(),
          ),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.pop(context);
              textCont.clear();
            },
            child: const Text('Cancel'),
          ),
          ElevatedButton(
            onPressed: () {
              add_item();
              Navigator.pop(context);
            },
            style: ElevatedButton.styleFrom(backgroundColor: Colors.deepPurple),
            child: const Text('Add', style: TextStyle(color: Colors.white)),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        title: const Text(
          "Task Manager",
          style: TextStyle(color: Colors.white),
        ),
        backgroundColor: Colors.deepPurple,
        centerTitle: true,
        actions: [
          IconButton(
            icon: const Icon(Icons.add_circle_outline,
                size: 35, color: Colors.white),
            onPressed: show_add,
          ),
        ],
      ),
      body: Column(
        children: [
           SizedBox(height: 15),
           Text(
            'Your Task Manager',
            style: TextStyle(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: Colors.deepPurple,
            ),
          ),
          SizedBox(height: 10),
          Expanded(
            child: list.isEmpty
                ? const Center(
              child: Text(
                'No tasks yet',
                style: TextStyle(fontSize: 18, color: Colors.black54),
              ),
            )
                : ListView.builder(
              itemCount: list.length,
              itemBuilder: (context, index) {
                return Card(
                  color: done[index] ? Colors.green[100] : Colors.white,
                  margin: EdgeInsets.symmetric(
                      horizontal: 12, vertical: 6),
                  child: ListTile(
                    leading: Checkbox(
                      value: done[index],
                      activeColor: Colors.deepPurple,
                      onChanged: (value) => change_done(index),
                    ),
                    title: Text(
                      list[index],
                      style: TextStyle(
                        fontSize: 18,
                        decoration: done[index]
                            ? TextDecoration.lineThrough
                            : TextDecoration.none,
                        color: done[index]
                            ? Colors.grey
                            : Colors.black87,
                      ),
                    ),
                    trailing: IconButton(
                      icon: Icon(Icons.delete, color: Colors.red),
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
