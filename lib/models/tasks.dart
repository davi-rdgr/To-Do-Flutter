import '../enum/tasksEnum.dart';

class Tasks {
  final String id;
  final String title;
  final String message;
  final DateTime date;
  Status status;

   Tasks({
    required this.id, 
    required this.title, 
    required this.message, 
    required this.date,
    required this.status
  });
}