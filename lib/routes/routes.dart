import 'package:flutter/material.dart';
import '../views/home.dart';
import '../views/deleted_task.dart';

class AppRoutes {
  static const HOME = '/';
  static const DELETED = '/deleted';

  static Map<String, WidgetBuilder> routes = {
    HOME: (context) => Home(),
    DELETED: (context) => DeletedTask()
  };
}