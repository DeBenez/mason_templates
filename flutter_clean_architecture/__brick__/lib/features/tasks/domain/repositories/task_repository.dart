import 'package:{{project_name}}/core/errors/app_result.dart';
import 'package:{{project_name}}/features/tasks/domain/entities/task.dart';

abstract interface class TaskRepository {
  Future<AppResult<List<Task>>> getTasks();
}
