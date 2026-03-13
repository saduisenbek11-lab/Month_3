
import 'package:flutter/material.dart';
import 'package:flutter_application_2_1/Add/add.dart';
import 'package:flutter_application_2_1/Nastroyki/nastroyki.dart';


class Task {
  String name;
  bool isDone;
  Task({required this.name, this.isDone = false});
}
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
    drawer: PageNastroiki(title: widget.title),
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
class PageNastroiki extends StatelessWidget {
  final String title; 
  const PageNastroiki({super.key, required this.title}); 

  @override
  Widget build(BuildContext context) {
    return Drawer( 
      child: ListView(
        padding: EdgeInsets.zero,
        children: [
          DrawerHeader(
            decoration: const BoxDecoration(color: Colors.white),
            child: Text(
              "", 
              style: const TextStyle(color: Colors.blue, fontSize: 18),
            ),
          ),
          drawerItem(
            context,
            icon: Icons.settings,
            title: 'Настройки',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => const Nastroyki()),
              );
            },
          ),
        ],
      ),
    );
  }

  Widget drawerItem(
    BuildContext context, {
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Icon(icon, color: Colors.black87),
      title: Text(title),
      onTap: onTap,
      horizontalTitleGap: 8,
    );
  }
}