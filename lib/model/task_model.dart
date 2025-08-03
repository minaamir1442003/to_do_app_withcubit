import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';
import 'package:hive/hive.dart';

part 'task_model.g.dart';

@HiveType(typeId: 0)
class TaskModel extends Equatable {
  @HiveField(0)
  final String id;

  @HiveField(1)
  final String task;

  @HiveField(2)
  final bool isDone;

  @HiveField(3)
final DateTime ? time;

  TaskModel({
    required this.id,
    required this.task,
    required this.isDone,
    this.time,
  });

  TaskModel copyWith({
    String? id,
    String? task,
    bool? isDone,
    DateTime? time,
  }) {
    return TaskModel(
      id: id ?? this.id,
      task: task ?? this.task,
      isDone: isDone ?? this.isDone,
      time: time 
    );
  }

  @override
  List<Object?> get props => [id, task, isDone, time];
}
