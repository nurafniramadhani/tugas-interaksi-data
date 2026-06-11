import 'package:flutter/material.dart';
import 'models/todo.dart';
import 'services/api_service.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Data Todo',
      home: TodoPage(),
    );
  }
}

class TodoPage extends StatelessWidget {
  TodoPage({super.key});

  final Future<List<Todo>> todos = ApiService.fetchTodos();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text("Data Todo"),
      ),
      body: FutureBuilder<List<Todo>>(
        future: todos,
        builder: (context, snapshot) {
          if (snapshot.connectionState ==
              ConnectionState.waiting) {
            return const Center(
              child: CircularProgressIndicator(),
            );
          }

          if (snapshot.hasError) {
            return Center(
              child: Text(
                "Error: ${snapshot.error}",
              ),
            );
          }

          final data = snapshot.data!;

          return ListView.builder(
            itemCount: data.length,
            itemBuilder: (context, index) {
              return Card(
                margin: const EdgeInsets.all(8),
                child: ListTile(
                  leading: Icon(
                    data[index].completed
                        ? Icons.check_circle
                        : Icons.circle_outlined,
                    color: data[index].completed
                        ? Colors.green
                        : Colors.grey,
                  ),
                  title: Text(data[index].title),
                  subtitle: Text(
                    "ID: ${data[index].id}",
                  ),
                ),
              );
            },
          );
        },
      ),
    );
  }
}