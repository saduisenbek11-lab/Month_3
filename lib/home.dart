import 'package:flutter/material.dart';
import 'add.dart';
import 'main.dart';

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key, required this.title});
  final String title;

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  List<Task> tasks = [];

 @override
Widget build(BuildContext context) {
  return Scaffold(
    appBar: AppBar(
      centerTitle: true,
      title: Text(
        widget.title,
        style: const TextStyle(),
      ),
      bottom: PreferredSize(
        preferredSize: const Size.fromHeight(1.0),
        child: Container(color: Colors.black, height: 1.0),
      ),
    ),
    body: Column(
      children: [
        const SizedBox(height: 20),
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: tasks.length,
            itemBuilder: (context, index) {
              return GestureDetector(
                onTap: () {
                  setState(() {
                    tasks[index].isDone = !tasks[index].isDone;
                  });
                },
                child: Container(
                  margin: const EdgeInsets.only(bottom: 12),
                  padding: const EdgeInsets.all(16),
                  decoration: BoxDecoration(
                    color: const Color.fromARGB(255, 59, 74, 87),
                    borderRadius: BorderRadius.circular(12),
                  ),
                  child: Row(
                    children: [
                      Icon(
                        tasks[index].isDone
                            ? Icons.check_box
                            : Icons.check_box_outline_blank,
                        color: Colors.white,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          tasks[index].name,
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 16,
                          
                          ),
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ), 
        ),
      ],
    ),
    floatingActionButton: FloatingActionButton.extended(
      onPressed: _naviagateToAddPage,
      label: const Text("Добавить задачу"),
      icon: const Icon(Icons.add),
    ),
    floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
  );
}

void _naviagateToAddPage() async {
  final result = await Navigator.push<String>(
    context,
    MaterialPageRoute(builder: (_) => const AddPage()),
  );
  
  if (result != null && result.isNotEmpty) {
    setState(() {
      tasks.add(Task(name: result));
    });
  }
}
}