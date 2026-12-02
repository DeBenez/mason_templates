import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:{{project_name}}/features/tasks/presentation/cubit/tasks_cubit.dart';
import 'package:{{project_name}}/features/tasks/presentation/cubit/tasks_state.dart';

class TasksScreen extends StatelessWidget {
  const TasksScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Starter tasks')),
      body: BlocBuilder<TasksCubit, TasksState>(
        builder: (context, state) => switch (state) {
          TasksInitial() || TasksLoading() => const Center(
            child: CircularProgressIndicator(),
          ),
          TasksLoaded(:final tasks) => ListView(
            children: [
              for (final task in tasks)
                ListTile(
                  leading: Icon(
                    task.isComplete
                        ? Icons.check_circle
                        : Icons.circle_outlined,
                  ),
                  title: Text(task.title),
                ),
            ],
          ),
          TasksError(:final message) => Center(child: Text(message)),
        },
      ),
    );
  }
}
