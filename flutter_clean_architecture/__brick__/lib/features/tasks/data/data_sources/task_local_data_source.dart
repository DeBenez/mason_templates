import 'package:{{project_name}}/features/tasks/domain/entities/task.dart';

class TaskLocalDataSource {
  Future<List<Task>> getTasks() async => const [
    Task(id: 1, title: 'Explore the starter architecture', isComplete: true),
    Task(id: 2, title: 'Add a feature of your own', isComplete: false),
  ];
}
