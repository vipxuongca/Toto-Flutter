import 'package:flutter/material.dart';
import 'api_service.dart';

void main() {
  runApp(const TodoApp());
}

class TodoApp extends StatelessWidget {
  const TodoApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'To Do List',
      theme: ThemeData(primarySwatch: Colors.blue),
      home: const TodoPage(),
    );
  }
}

class TodoPage extends StatefulWidget {
  const TodoPage({super.key});

  @override
  State<TodoPage> createState() => _TodoPageState();
}

class _TodoPageState extends State<TodoPage> {
  late Future<List<dynamic>> todos;
  final TextEditingController _titleCtrl = TextEditingController();
  final TextEditingController _descCtrl = TextEditingController();

  @override
  void initState() {
    super.initState();
    todos = ApiService.getTodos();
  }

  void _refresh() {
    setState(() {
      todos = ApiService.getTodos();
    });
  }

  void _addTodo() async {
    if (_titleCtrl.text.isNotEmpty) {
      await ApiService.addTodo(_titleCtrl.text, _descCtrl.text);
      _titleCtrl.clear();
      _descCtrl.clear();
      _refresh();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text("Todo App")),
      body: FutureBuilder<List<dynamic>>(
        future: todos,
        builder: (context, snapshot) {
          if (snapshot.connectionState == ConnectionState.waiting) {
            return const Center(child: CircularProgressIndicator());
          } else if (snapshot.hasError) {
            return Center(child: Text("Error: ${snapshot.error}"));
          } else if (!snapshot.hasData || snapshot.data!.isEmpty) {
            return const Center(child: Text("No todos yet"));
          }
          final items = snapshot.data!;
          return ListView.builder(
            itemCount: items.length,
            itemBuilder: (context, index) {
              final todo = items[index];
              return ListTile(
                title: Text(
                  todo['title'],
                  style: TextStyle(
                    decoration: todo['status'] == 'done'
                        ? TextDecoration.lineThrough
                        : TextDecoration.none,
                    color: todo['status'] == 'done'
                        ? Colors
                              .black54 // dimmed
                        : Colors.black, // normal
                  ),
                ),
                subtitle: Text(
                  todo['description'] ?? "",
                  style: TextStyle(
                    decoration: todo['status'] == 'done'
                        ? TextDecoration.lineThrough
                        : TextDecoration.none,
                    color: todo['status'] == 'done'
                        ? Colors
                              .black38 // dimmed more
                        : Colors.black87,
                  ),
                ),
                trailing: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    IconButton(
                      icon: Icon(
                        todo['status'] == 'done'
                            ? Icons.check_box
                            : Icons.check_box_outline_blank,
                      ),
                      onPressed: () async {
                        await ApiService.toggleStatus(todo['title']);
                        _refresh();
                      },
                    ),
                    IconButton(
                      icon: const Icon(Icons.delete, color: Colors.red),
                      onPressed: () async {
                        await ApiService.deleteTodo(todo['title']);
                        _refresh();
                      },
                    ),
                  ],
                ),
              );
            },
          );
        },
      ),
      bottomNavigationBar: Padding(
        padding: const EdgeInsets.all(8.0),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            TextField(
              controller: _titleCtrl,
              decoration: const InputDecoration(labelText: "Title"),
            ),
            TextField(
              controller: _descCtrl,
              decoration: const InputDecoration(labelText: "Description"),
            ),
            ElevatedButton(onPressed: _addTodo, child: const Text("Add Todo")),
          ],
        ),
      ),
    );
  }
}
