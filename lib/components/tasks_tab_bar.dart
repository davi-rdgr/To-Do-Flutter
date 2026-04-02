import 'package:flutter/material.dart';
import '../enum/tasksEnum.dart';
import '../components/task_card.dart';
import '../models/tasks.dart';

class TasksTabBar extends StatefulWidget {
  final List<Tasks> mock;
  final Function getTasks;
  final Function(Tasks tasks) editTask;

  const TasksTabBar({
    required this.mock, 
    required this.getTasks, 
    required this.editTask,
    super.key
  });

  @override
  State<TasksTabBar> createState() => _TasksTabBarState();
}

class _TasksTabBarState extends State<TasksTabBar> {
  _changeCardState(Tasks tasks, Status status) {
    setState(() {
      tasks.status = status;
    });
  }

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Container(
        width: double.infinity,
        child: Column(
          children: [
            widget.mock.isNotEmpty
                ? Expanded(
                    child: Column(
                      children: [
                        Container(
                          width: double.infinity,
                          child: TabBar(
                            indicatorSize: TabBarIndicatorSize.tab,
                            dividerColor: Colors.transparent,
                            tabs: const [
                              Tab(text: 'To do'),
                              Tab(text: 'Doing'),
                              Tab(text: 'Done'),
                            ],
                          ),
                        ),
                        Expanded(
                          child: TabBarView(
                            children: [
                              widget.getTasks(Status.todo).isNotEmpty
                                  ? ListView.builder(
                                      padding: EdgeInsets.all(10),
                                      itemCount: widget.getTasks(Status.todo).length,
                                      itemBuilder: (ctx, index) {
                                        return TaskCard(
                                          task: widget.getTasks(Status.todo)[index],
                                          onAction: _changeCardState,
                                          editTask: widget.editTask
                                        );
                                      },
                                    )
                                  : Container(
                                      margin: EdgeInsets.only(top: 20),
                                      child: Text(
                                        'Sem tarefas por enquanto!',
                                        textAlign: TextAlign.center,
                                        style: TextStyle(fontSize: 20),
                                      ),
                                    ),
                              widget.getTasks(Status.doing).isNotEmpty
                                  ? ListView.builder(
                                      padding: EdgeInsets.all(10),
                                      itemCount: widget.getTasks(Status.doing).length,
                                      itemBuilder: (ctx, index) {
                                        return TaskCard(
                                          task: widget.getTasks(Status.doing)[index],
                                          onAction: _changeCardState,
                                          editTask: widget.editTask
                                        );
                                      },
                                    )
                                  : Container(
                                      margin: EdgeInsets.only(top: 20),
                                      child: Text(
                                        'Nada para ser feito!',
                                        textAlign: TextAlign.center,
                                        style: TextStyle(fontSize: 20),
                                      ),
                                    ),
                              widget.getTasks(Status.done).isNotEmpty
                                  ? ListView.builder(
                                      padding: EdgeInsets.all(10),
                                      itemCount: widget.getTasks(Status.done).length,
                                      itemBuilder: (ctx, index) {
                                        return TaskCard(
                                          task: widget.getTasks(Status.done)[index],
                                          onAction: _changeCardState,
                                          editTask: widget.editTask
                                        );
                                      },
                                    )
                                  : Container(
                                      margin: EdgeInsets.only(top: 20),
                                      child: Text(
                                        'Nada finalizado?',
                                        textAlign: TextAlign.center,
                                        style: TextStyle(fontSize: 20),
                                      ),
                                    ),
                            ],
                          ),
                        ),
                      ],
                    ),
                  )
                : Column(
                    children: [
                      Container(
                        margin: EdgeInsets.only(top: 20),
                        child: Text(
                          'Você ainda não tem tarefas!',
                          style: TextStyle(fontSize: 20),
                        ),
                      ),
                      Container(
                        height: 250,
                        child: Image.asset(
                          'images/notask.png',
                          fit: BoxFit.contain,
                        ),
                      ),
                    ],
                  ),
          ],
        ),
      ),
    );
  }
}
