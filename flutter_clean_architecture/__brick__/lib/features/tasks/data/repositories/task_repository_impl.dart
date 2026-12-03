import 'package:{{project_name}}/core/errors/app_failure.dart';
import 'package:{{project_name}}/core/errors/app_result.dart';
import 'package:{{project_name}}/features/tasks/data/data_sources/task_local_data_source.dart';
import 'package:{{project_name}}/features/tasks/domain/entities/task.dart';
import 'package:{{project_name}}/features/tasks/domain/repositories/task_repository.dart';
import 'package:fpdart/fpdart.dart' show Left, Right;

class TaskRepositoryImpl implements TaskRepository {
  const TaskRepositoryImpl(this._dataSource);

  final TaskLocalDataSource _dataSource;

  @override
  Future<AppResult<List<Task>>> getTasks() async {
    try {
      return Right(await _dataSource.getTasks());
    } on Exception {
      return const Left(AppFailure('Tasks could not be loaded.'));
    }
  }
}
