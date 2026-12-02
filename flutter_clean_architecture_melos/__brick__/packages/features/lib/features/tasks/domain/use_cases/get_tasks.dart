import 'package:core/errors/app_result.dart';
import 'package:features/features/tasks/domain/entities/task.dart';
import 'package:features/features/tasks/domain/repositories/task_repository.dart';

class GetTasks {
  const GetTasks(this._repository);

  final TaskRepository _repository;

  Future<AppResult<List<Task>>> call() => _repository.getTasks();
}
