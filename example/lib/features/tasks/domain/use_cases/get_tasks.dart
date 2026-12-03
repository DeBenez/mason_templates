import 'package:example/core/errors/app_result.dart';
import 'package:example/features/tasks/domain/entities/task.dart';
import 'package:example/features/tasks/domain/repositories/task_repository.dart';

class GetTasks {
  const GetTasks(this._repository);

  final TaskRepository _repository;

  Future<AppResult<List<Task>>> call() => _repository.getTasks();
}
