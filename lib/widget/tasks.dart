import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:to_do_app_byvubit/all_tasks.dart';
import 'package:to_do_app_byvubit/cubit/task_cubit.dart';
import 'package:to_do_app_byvubit/cubit/task_state.dart';
import 'package:to_do_app_byvubit/done_tasks.dart';
import 'package:to_do_app_byvubit/not_done_task.dart';

class tasks extends StatelessWidget {
  const tasks({
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    return Expanded(
      child: BlocBuilder<TaskCubit, TaskState>(
        builder: (context, state) {
          final allTasks = state.tasks;
          final notDoneTasks =
              allTasks.where((task) => !task.isDone).toList();
          final doneTasks =
              allTasks.where((task) => task.isDone).toList();
          return TabBarView(
            children: [
              AllTasks(tasks: allTasks),
    
              NotDoneTask(tasks: notDoneTasks),
    
              DoneTasks(tasks: doneTasks),
            ],
          );
        },
      ),
    );
  }
}