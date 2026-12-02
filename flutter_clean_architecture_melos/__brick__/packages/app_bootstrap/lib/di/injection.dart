import 'package:app_bootstrap/di/locator.dart';
import 'package:core/network/dio_factory.dart';
import 'package:dio/dio.dart';
import 'package:features/features/tasks/data/data_sources/task_local_data_source.dart';
import 'package:features/features/tasks/data/repositories/task_repository_impl.dart';
import 'package:features/features/tasks/domain/repositories/task_repository.dart';
import 'package:features/features/tasks/domain/use_cases/get_tasks.dart';
import 'package:features/features/tasks/presentation/cubit/tasks_cubit.dart';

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
