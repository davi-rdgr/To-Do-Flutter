import 'package:flutter/material.dart';
import 'package:flutter_to_do/models/tasks.dart';
import '../components/adaptative_datepicker.dart';
import '../enum/tasksEnum.dart';
import 'package:uuid/uuid.dart';

class ManagerTask extends StatefulWidget {
  final void Function(Tasks)? addTask;
  final void Function(Tasks)? editTask;
  final Tasks? task;
  const ManagerTask({
    this.addTask, 
    this.editTask,
    this.task, 
    super.key
  });

  @override
  State<ManagerTask> createState() => _AddTaskState();
}

class _AddTaskState extends State<ManagerTask> {
  final titleController = TextEditingController();
  final descriptionController = TextEditingController();
  DateTime? selectedDate;

  void _addTask() {
    if (titleController.text.isNotEmpty &&
        descriptionController.text.isNotEmpty &&
        selectedDate != null) {

      final newTask = Tasks(
        id: Uuid().v4(),
        title: titleController.text,
        message: descriptionController.text,
        date: selectedDate!,
        status: Status.todo,
      );

      widget.addTask!(newTask);
      Navigator.of(context).pop();
    }
  }

  void _editTask() {
    if (titleController.text.isNotEmpty &&
        descriptionController.text.isNotEmpty &&
        selectedDate != null) {

        final editedTask = Tasks(
          id: widget.task!.id,
          title: titleController.text,
          message: descriptionController.text,
          date: selectedDate!,
          status: widget.task!.status
        );

      widget.editTask!(editedTask);
      Navigator.of(context).pop();
    }
  }

  @override
  void initState() {
    super.initState();
    titleController.text = widget.addTask != null ? '' : (widget.task?.title ?? '');
    descriptionController.text = widget.addTask != null ? '' : (widget.task?.message ?? '');
    selectedDate = widget.addTask != null ? null : widget.task?.date;
  }

  @override
  void dispose() {
    titleController.dispose();
    descriptionController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(10),
      height: MediaQuery.of(context).size.height * 0.6,
      child: Form(
        child: ListView(
          children: [
            Text(
              widget.addTask != null ? 'Adicionar Tarefa' : 'Editar Tarefa',
              style: TextStyle(fontSize: 20),
            ),
            TextFormField(
              controller: titleController,
              decoration: InputDecoration(
                labelText: 'Título'
              ),
              
              textInputAction: TextInputAction.next,
            ),
            TextFormField(
              controller: descriptionController,
              decoration: InputDecoration(
                labelText: 'Descrição'
              ),
              textInputAction: TextInputAction.next,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                AdaptativeDatePicker(
                  selectedDate: selectedDate,
                  onDateChanged: (newDate) {
                    setState(() {
                      selectedDate = newDate;
                    });
                  },
                ),
                ElevatedButton(
                  onPressed: widget.addTask != null ? _addTask : _editTask, 
                  child: Text(widget.addTask != null ? 'Adicionar' : 'Editar')
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
