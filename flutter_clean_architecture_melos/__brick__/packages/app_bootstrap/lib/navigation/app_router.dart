import 'dart:async';

import 'package:app_bootstrap/di/locator.dart';
import 'package:features/features/tasks/presentation/cubit/tasks_cubit.dart';
import 'package:features/features/tasks/presentation/screens/tasks_screen.dart';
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
