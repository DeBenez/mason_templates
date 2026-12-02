import 'package:bloc_test/bloc_test.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:fpdart/fpdart.dart';
import 'package:{{project_name}}/core/errors/app_failure.dart';
import 'package:{{project_name}}/features/tasks/domain/entities/task.dart';
import 'package:{{project_name}}/features/tasks/domain/repositories/task_repository.dart';
import 'package:{{project_name}}/features/tasks/domain/use_cases/get_tasks.dart';
import 'package:{{project_name}}/features/tasks/presentation/cubit/tasks_cubit.dart';
import 'package:{{project_name}}/features/tasks/presentation/cubit/tasks_state.dart';

void main() {
  const tasks = [Task(id: 1, title: 'Sample', isComplete: false)];

  blocTest<TasksCubit, TasksState>(
    'emits loading and loaded states when loading succeeds',
    build: () => TasksCubit(
      GetTasks(_FakeTaskRepository(const Right(tasks))),
    ),
    act: (cubit) => cubit.loadTasks(),
    expect: () => [const TasksLoading(), const TasksLoaded(tasks)],
  );

  blocTest<TasksCubit, TasksState>(
    'emits loading and error states when loading fails',
    build: () => TasksCubit(
      GetTasks(
        _FakeTaskRepository(const Left(AppFailure('Unavailable.'))),
      ),
    ),
    act: (cubit) => cubit.loadTasks(),
    expect: () => [const TasksLoading(), const TasksError('Unavailable.')],
  );
}

class _FakeTaskRepository implements TaskRepository {
  const _FakeTaskRepository(this.result);

  final Either<AppFailure, List<Task>> result;

  @override
  Future<Either<AppFailure, List<Task>>> getTasks() async => result;
}
