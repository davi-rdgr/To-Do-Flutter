import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:percent_indicator/percent_indicator.dart';
import '../models/tasks.dart';
import '../enum/tasksEnum.dart';
import '../components/add_task.dart';

class TaskCard extends StatefulWidget {
  final Tasks task;
  final Function(Tasks tasks, Status status)? onAction;
  final Function(Tasks tasks)? editTask;

  const TaskCard({required this.task, this.onAction, this.editTask, super.key});

  @override
  State<TaskCard> createState() => _TaskCardState();
}

class _TaskCardState extends State<TaskCard> {
  Status? selectedItem;

  @override
  Widget build(BuildContext context) {
    final Duration duration = widget.task.date.difference(
      DateTime.now().toLocal(),
    );
    final int days = duration.inDays;
    final int hours = duration.inHours % 24;
    final int minutes = duration.inMinutes % 60;

    String _timeController(int days, int hours, int minutes) {
      if (days != 0) {
        return 'Restam $days dias, $hours h e $minutes min';
      } else if (hours != 0) {
        return 'Restam $hours h e $minutes min';
      } else if (hours <= 0 && minutes > 0) {
        return 'Restam $minutes min';
      } else {
        return 'Prazo finalizado';
      }
    }

    

    return Card(
      clipBehavior: Clip.hardEdge,
      child: Column(
        children: [
          ListTile(
            leading: switch (widget.task.status) {
              Status.todo => Icon(Icons.watch_later_outlined),
              Status.doing => Icon(Icons.start_outlined),
              Status.done => Icon(Icons.done),
              Status.delete => Icon(Icons.delete_outline),
            },
            title: Text(widget.task.title),
            subtitle: Text(widget.task.message),
          ),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Padding(
                padding: const EdgeInsets.all(10),
                child: Text(_timeController(days, hours, minutes)),
              ),
              Row(
                children: [
                  if (widget.task.status != Status.delete)
                    IconButton(
                      onPressed: () {
                        showModalBottomSheet(
                          context: context,
                          isScrollControlled: true,
                          shape: const RoundedRectangleBorder(
                            borderRadius: BorderRadius.vertical(
                              top: Radius.circular(20),
                            ),
                          ),
                          builder: (_) => ManagerTask(
                            editTask: widget.editTask,
                            task: widget.task,
                          ),
                        );
                      },
                      icon: Icon(Icons.edit_outlined),
                    ),
                  if (widget.task.status != Status.delete)
                    PopupMenuButton<Status>(
                      initialValue: selectedItem,
                      onSelected: (Status item) {
                        widget.onAction!(widget.task, item);
                      },
                      itemBuilder: (BuildContext context) =>
                          <PopupMenuEntry<Status>>[
                            if (widget.task.status != Status.todo)
                              const PopupMenuItem<Status>(
                                value: Status.todo,
                                child: ListTile(
                                  leading: Icon(Icons.watch_later_outlined),
                                  title: Text('Mover para to do'),
                                ),
                              ),
                            if (widget.task.status != Status.doing)
                              const PopupMenuItem<Status>(
                                value: Status.doing,
                                child: ListTile(
                                  leading: Icon(Icons.start_outlined),
                                  title: Text('Mover para doing'),
                                ),
                              ),
                            if (widget.task.status != Status.done)
                              const PopupMenuItem<Status>(
                                value: Status.done,
                                child: ListTile(
                                  leading: Icon(Icons.done),
                                  title: Text('Mover para done'),
                                ),
                              ),
                            const PopupMenuDivider(),
                            const PopupMenuItem<Status>(
                              value: Status.delete,
                              child: ListTile(
                                leading: Icon(Icons.delete_outline),
                                title: Text('Remover'),
                              ),
                            ),
                          ],
                    ),
                ],
              ),
            ],
          ),
          LayoutBuilder(
            builder: (context, constraints) => LinearPercentIndicator(
              width: constraints.maxWidth,
              lineHeight: 6,
              percent: 0.5,
              backgroundColor: const Color.fromARGB(179, 237, 236, 236),
              progressColor: Theme.of(context).primaryColor,
              barRadius: Radius.circular(50),
              padding: EdgeInsets.fromLTRB(0, 0, 0, 0),
            ),
          ),
        ],
      ),
    );
  }
}
