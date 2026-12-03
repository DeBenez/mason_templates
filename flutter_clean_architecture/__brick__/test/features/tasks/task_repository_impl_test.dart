import 'package:{{project_name}}/core/errors/app_failure.dart';
import 'package:{{project_name}}/features/tasks/data/data_sources/task_local_data_source.dart';
import 'package:{{project_name}}/features/tasks/data/repositories/task_repository_impl.dart';
import 'package:{{project_name}}/features/tasks/domain/entities/task.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart' show Left, Right;

void main() {
  const tasks = [Task(id: 1, title: 'Sample', isComplete: false)];

  test('returns tasks when the data source succeeds', () async {
    final repository = TaskRepositoryImpl(_FakeTaskLocalDataSource(tasks));

    expect(
      await repository.getTasks(),
      const Right<AppFailure, List<Task>>(tasks),
    );
  });

  test('maps a data source exception to an app failure', () async {
    final repository = TaskRepositoryImpl(_FailingTaskLocalDataSource());

    expect(
      await repository.getTasks(),
      const Left<AppFailure, List<Task>>(
        AppFailure('Tasks could not be loaded.'),
      ),
    );
  });
}

class _FakeTaskLocalDataSource extends TaskLocalDataSource {
  _FakeTaskLocalDataSource(this.tasks);

  final List<Task> tasks;

  @override
  Future<List<Task>> getTasks() async => tasks;
}

class _FailingTaskLocalDataSource extends TaskLocalDataSource {
  @override
  Future<List<Task>> getTasks() async =>
      throw Exception('Storage unavailable.');
}
