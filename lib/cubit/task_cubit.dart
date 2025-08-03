
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:hive/hive.dart';
import 'package:to_do_app_byvubit/cubit/task_state.dart';
import 'package:to_do_app_byvubit/model/task_model.dart';
import 'package:uuid/uuid.dart';

class TaskCubit extends Cubit<TaskState> {
  late Box<TaskModel> taskBox;

  TaskCubit() : super(TaskInitial()) {
    taskBox = Hive.box<TaskModel>('tasks');
    emit(TaskUpdate(taskBox.values.toList()));
  }

void createTask(String task, [DateTime? time_chose]) {
  final model = TaskModel(
    id: const Uuid().v4(),
    task: task,
    isDone: false,
    time: time_chose,
  );

  taskBox.put(model.id, model);
  emit(TaskUpdate(taskBox.values.toList()));


}



  void removeTask(String id) {
    taskBox.delete(id);
    emit(TaskUpdate(taskBox.values.toList()));
  }

  void toggleTaskCheck(String id) {
    final task = taskBox.get(id);
    if (task != null) {
      final updated = task.copyWith(isDone: !task.isDone);
      taskBox.put(id, updated);
      emit(TaskUpdate(taskBox.values.toList()));
    }
  }
}
