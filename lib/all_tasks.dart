import 'package:flutter/material.dart';
import 'package:to_do_app_byvubit/model/task_model.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:to_do_app_byvubit/cubit/task_cubit.dart';

class AllTasks extends StatefulWidget {
  final List<TaskModel> tasks;

  const AllTasks({super.key, required this.tasks});

  @override
  State<AllTasks> createState() => _AllTasksState();
}

class _AllTasksState extends State<AllTasks> {
  @override
  Widget build(BuildContext context) {
    if (widget.tasks.isEmpty) {
      return const Center(child: Text("No tasks found."));
    }

    return ListView.builder(
      itemCount: widget.tasks.length,
      itemBuilder: (context, index) {
        final task = widget.tasks[index];
        return Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 8),
          child: Card(
            elevation: 3,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            child: Column(
              children: [
                ListTile(
                  contentPadding: const EdgeInsets.symmetric(
                    horizontal: 16,
                    vertical: 12,
                  ),
                  leading: IconButton(
                    icon: Icon(
                      task.isDone
                          ? Icons.check_circle
                          : Icons.radio_button_unchecked,
                      color: task.isDone ? Colors.green : Colors.grey,
                    ),
                    onPressed: () {
                      context.read<TaskCubit>().toggleTaskCheck(task.id);
                    },
                  ),
                  title: Text(
                    task.task,
                    style: TextStyle(
                      fontSize: 18,
                      decoration:
                          task.isDone ? TextDecoration.lineThrough : null,
                    ),
                  ),
                  trailing: IconButton(
                    icon: const Icon(Icons.delete, color: Colors.redAccent),
                    onPressed: () {
                      context.read<TaskCubit>().removeTask(task.id);
                    },
                  ),
                ),
                if (task.time != null)
                  Padding(
                    padding: const EdgeInsets.only(bottom: 12),
                    child: Text(
                      "Time: ${TimeOfDay.fromDateTime(task.time!).format(context)}",
                      style: const TextStyle(fontSize: 16, color: Colors.teal),
                    ),
                  ),
              ],
            ),
          ),
        );
      },
    );
  }
}
