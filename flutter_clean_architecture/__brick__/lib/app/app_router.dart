import 'dart:async';

import 'package:{{project_name}}/app/di/injection.dart';
import 'package:{{project_name}}/features/tasks/presentation/cubit/tasks_cubit.dart';
import 'package:{{project_name}}/features/tasks/presentation/screens/tasks_screen.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/tasks',
  routes: [
    GoRoute(
      path: '/tasks',
      builder: (context, state) => BlocProvider(
        create: (_) {
          final cubit = locator<TasksCubit>();
          unawaited(cubit.loadTasks());
          return cubit;
        },
        child: const TasksScreen(),
      ),
    ),
  ],
);
