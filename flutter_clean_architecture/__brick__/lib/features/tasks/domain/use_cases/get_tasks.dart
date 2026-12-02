import 'package:{{project_name}}/core/errors/app_result.dart';
import 'package:{{project_name}}/features/tasks/domain/entities/task.dart';
import 'package:{{project_name}}/features/tasks/domain/repositories/task_repository.dart';

class GetTasks {
  const GetTasks(this._repository);

  final TaskRepository _repository;

  Future<AppResult<List<Task>>> call() => _repository.getTasks();
}
