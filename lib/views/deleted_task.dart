import 'package:flutter/material.dart';
import '../models/tasks.dart';
import '../components/task_card.dart';

class DeletedTask extends StatelessWidget {
  const DeletedTask({super.key});

  @override
  Widget build(BuildContext context) {
    final mock =
        ModalRoute.of(context)!.settings.arguments as List<Tasks>? ?? [];

    return Scaffold(
      appBar: AppBar(title: Text('To Do Task Manager!')),
      body: ListView.builder(
        padding: EdgeInsets.all(10),
        itemCount: mock.length,
        itemBuilder: (ctx, index) {
          return TaskCard(
            task: mock[index]
          );
        },
      ),
    );
  }
}
