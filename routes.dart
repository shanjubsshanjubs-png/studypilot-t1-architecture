import 'package:flutter/material.dart';

import '../core/models/task_item.dart';
import '../features/tasks/task_detail_screen.dart';
import 'main_shell.dart';

/// Central place for every route name in the app.
class AppRoutes {
  AppRoutes._();

  static const String shell = '/';
  static const String taskDetail = '/task-detail';

  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case taskDetail:
        final task = settings.arguments as TaskItem;
        return MaterialPageRoute<void>(
          builder: (_) => TaskDetailScreen(task: task),
          settings: settings,
        );
      case shell:
      default:
        return MaterialPageRoute<void>(
          builder: (_) => const MainShell(),
          settings: settings,
        );
    }
  }
}
