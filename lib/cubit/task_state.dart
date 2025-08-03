import 'package:to_do_app_byvubit/model/task_model.dart';

sealed class TaskState {
  final List<TaskModel> tasks;
  const TaskState(this.tasks);
}

class TaskInitial extends TaskState {
  TaskInitial() : super([]);
}

class TaskUpdate extends TaskState {
  TaskUpdate(List<TaskModel> tasks) : super(tasks);
}
