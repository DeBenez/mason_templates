import 'package:dio/dio.dart';
import 'package:get_it/get_it.dart';
import 'package:{{project_name}}/core/network/dio_factory.dart';
import 'package:{{project_name}}/features/tasks/data/data_sources/task_local_data_source.dart';
import 'package:{{project_name}}/features/tasks/data/repositories/task_repository_impl.dart';
import 'package:{{project_name}}/features/tasks/domain/repositories/task_repository.dart';
import 'package:{{project_name}}/features/tasks/domain/use_cases/get_tasks.dart';
import 'package:{{project_name}}/features/tasks/presentation/cubit/tasks_cubit.dart';

final GetIt locator = GetIt.instance;

void configureDependencies() {
  if (locator.isRegistered<Dio>()) return;

  locator
    ..registerLazySingleton<Dio>(createDio)
    ..registerLazySingleton<TaskLocalDataSource>(TaskLocalDataSource.new)
    ..registerLazySingleton<TaskRepository>(
      () => TaskRepositoryImpl(locator<TaskLocalDataSource>()),
    )
    ..registerLazySingleton<GetTasks>(
      () => GetTasks(locator<TaskRepository>()),
    )
    ..registerFactory<TasksCubit>(
      () => TasksCubit(locator<GetTasks>()),
    );
}
