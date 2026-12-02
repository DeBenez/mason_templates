import 'package:core/errors/app_result.dart';
import 'package:features/features/tasks/domain/entities/task.dart';

abstract interface class TaskRepository {
  Future<AppResult<List<Task>>> getTasks();
}
