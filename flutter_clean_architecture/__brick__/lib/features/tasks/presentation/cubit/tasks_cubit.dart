import 'package:{{project_name}}/features/tasks/domain/use_cases/get_tasks.dart';
import 'package:{{project_name}}/features/tasks/presentation/cubit/tasks_state.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TasksCubit extends Cubit<TasksState> {
  TasksCubit(this._getTasks) : super(const TasksInitial());

  final GetTasks _getTasks;

  Future<void> loadTasks() async {
    emit(const TasksLoading());
    final result = await _getTasks();
    if (isClosed) return;

    result.fold(
      (failure) => emit(TasksError(failure.message)),
      (tasks) => emit(TasksLoaded(tasks)),
    );
  }
}
