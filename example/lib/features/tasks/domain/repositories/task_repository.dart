import 'package:example/core/errors/app_result.dart';
import 'package:example/features/tasks/domain/entities/task.dart';

abstract interface class TaskRepository {
  Future<AppResult<List<Task>>> getTasks();
}
