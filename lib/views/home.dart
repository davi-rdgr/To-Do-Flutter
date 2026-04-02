import 'package:flutter/material.dart';
import '../components/add_task.dart';
import '../components/tasks_tab_bar.dart';
import '../models/tasks.dart';
import '../enum/tasksEnum.dart';
import '../routes/routes.dart';

class Home extends StatefulWidget {
  const Home({super.key});

  @override
  State<Home> createState() => _HomeState();
}

class _HomeState extends State<Home> {
  List<Tasks> mock = [];

  List<Tasks> getTasks(Status status) {
    return mock.where((task) => task.status == status).toList();
  }

  void addTask(Tasks task) {
    setState(() {
      mock.add(task);
    });
  }

  void editTask(Tasks task) {
    setState(() {
      final index = mock.indexWhere((t) => t.id == task.id);

      if (index != -1) {
        mock[index] = task;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('To Do Task Manager!')),
      endDrawer: Drawer(
        child: ListView(
          padding: EdgeInsets.all(0),
          children: [
            DrawerHeader(
              decoration: BoxDecoration(color: Theme.of(context).primaryColor),
              child: Text(
                'Menu',
                style: TextStyle(color: Colors.white, fontSize: 24),
              ),
            ),
            ListTile(
              leading: Icon(Icons.delete_outlined),
              title: Text('Excluídos'),
              onTap: () {
                Navigator.pushNamed(
                  context, 
                  AppRoutes.DELETED,
                  arguments: getTasks(Status.delete)  
                );
              },
            ),
          ],
        ),
      ),
      body: Padding(
        padding: const EdgeInsets.only(bottom: 100),
        child: TasksTabBar(
          mock: mock, 
          getTasks: getTasks,
          editTask: editTask
        ),
      ),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
      floatingActionButton: Builder(
        builder: (context) {
          return FloatingActionButton(
            onPressed: () {
              showModalBottomSheet(
                context: context,
                isScrollControlled: true,
                shape: const RoundedRectangleBorder(
                  borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
                ),
                builder: (_) => ManagerTask(addTask: addTask),
              );
            },
            child: const Icon(Icons.add),
          );
        },
      ),
    );
  }
}
