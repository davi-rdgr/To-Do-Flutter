import 'package:flutter/material.dart';
import 'theme/app_theme.dart';
import '../models/tasks.dart';
import '../enum/tasksEnum.dart';

import 'routes/routes.dart';

main() {
  runApp(MyHomePage());
}

class MyHomePage extends StatefulWidget {
  const MyHomePage({super.key});

  @override
  State<MyHomePage> createState() => _MyHomePageState();
}

class _MyHomePageState extends State<MyHomePage> {
  List<Tasks> mock = [];

  List<Tasks> getTasks(Status status) {
    return mock.where((task) => task.status == status).toList();
  }

  void addTask(Tasks task) {
    setState(() {
      mock.add(task);
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      initialRoute: AppRoutes.HOME,
      routes: AppRoutes.routes,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.lightTheme,
    );
  }
}
