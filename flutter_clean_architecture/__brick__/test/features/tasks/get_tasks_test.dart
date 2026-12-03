import 'package:{{project_name}}/core/errors/app_failure.dart';
import 'package:{{project_name}}/features/tasks/domain/entities/task.dart';
import 'package:{{project_name}}/features/tasks/domain/repositories/task_repository.dart';
import 'package:{{project_name}}/features/tasks/domain/use_cases/get_tasks.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart' show Either, Left, Right;

void main() {
  test('returns tasks from the repository', () async {
    const tasks = [Task(id: 1, title: 'Sample', isComplete: false)];
    final useCase = const GetTasks(_FakeTaskRepository(Right(tasks)));

    expect(await useCase(), const Right<AppFailure, List<Task>>(tasks));
  });

  test('forwards a repository failure', () async {
    const failure = AppFailure('Unavailable.');
    final useCase = const GetTasks(_FakeTaskRepository(Left(failure)));

    expect(await useCase(), const Left<AppFailure, List<Task>>(failure));
  });
}

class _FakeTaskRepository implements TaskRepository {
  const _FakeTaskRepository(this.result);

  final Either<AppFailure, List<Task>> result;

  @override
  Future<Either<AppFailure, List<Task>>> getTasks() async => result;
}
