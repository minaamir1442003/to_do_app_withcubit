import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:hive_flutter/hive_flutter.dart';
import 'package:to_do_app_byvubit/cubit/task_cubit.dart';
import 'package:to_do_app_byvubit/model/task_model.dart';

import 'package:to_do_app_byvubit/widget/head.dart';
import 'package:to_do_app_byvubit/widget/tabpar.dart';
import 'package:to_do_app_byvubit/widget/tasks.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // Hive setup
  await Hive.initFlutter();
  Hive.registerAdapter(TaskModelAdapter());
  await Hive.openBox<TaskModel>('tasks');

  // Run app
  runApp(ScreenUtilInit(
    designSize: const Size(360, 690),
    builder: (context, child) => MyApp(),
  ));
}




class MyApp extends StatelessWidget {
  MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(400, 400),
      minTextAdapt: true,
      child: BlocProvider(
        create: (context) => TaskCubit(),
        child: MaterialApp(
          debugShowCheckedModeBanner: false,
          title: 'To Do App',
          theme: ThemeData(useMaterial3: true, colorSchemeSeed: Colors.teal),
          home: HomeScreen(),
        ),
      ),
    );
  }
}

class HomeScreen extends StatelessWidget {
  HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return DefaultTabController(
      length: 3,
      child: Scaffold(
        body: Stack(
          children: [
            Column(
              children: [
                SizedBox(height: 20.h),
                Head(),
                SizedBox(height: 10.h),
                tabpar(),
                tasks(),
              ],
            ),
            Align(
              alignment: Alignment.bottomCenter,
              child: ElevatedButton(
                style: ButtonStyle(
                  fixedSize: WidgetStatePropertyAll(
                    Size(double.infinity, 31.h),
                  ),
                  backgroundColor: WidgetStatePropertyAll(Colors.blue),
                ),
                onPressed: () {
                  TextEditingController taskController =
                      TextEditingController();
                  TimeOfDay? selectedTime;

                  showDialog(
                    context: context,
                    builder: (context) {
                      return StatefulBuilder(
                        builder: (context, setState) {
                          return AlertDialog(
                            shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(20),
                            ),
                            title: const Text(
                              "Add New Task",
                              style: TextStyle(
                                fontWeight: FontWeight.bold,
                                fontSize: 22,
                              ),
                            ),
                            content: Column(
                              mainAxisSize: MainAxisSize.min,
                              children: [
                                TextField(
                                  controller: taskController,
                                  decoration: InputDecoration(
                                    hintText: "Enter your task",
                                    border: OutlineInputBorder(
                                      borderRadius: BorderRadius.circular(12),
                                    ),
                                  ),
                                ),
                                const SizedBox(height: 20),
                                ElevatedButton(
                                  onPressed: () async {
                                    final pickedTime = await showTimePicker(
                                      context: context,
                                      initialTime: TimeOfDay.now(),
                                    );
                                    if (pickedTime != null) {
                                      setState(() {
                                        selectedTime = pickedTime;
                                      });
                                    }
                                  },
                                  child: Text(
                                    selectedTime != null
                                        ? "Time selected: ${selectedTime!.format(context)}"
                                        : "Choose time (optional)",
                                  ),
                                ),

                                ElevatedButton(
                                  onPressed: () {
                                    final taskText = taskController.text;

                                    if (taskText.isNotEmpty) {
                                      DateTime? selectedDateTime;
                                      if (selectedTime != null) {
                                        final now = DateTime.now();
                                        selectedDateTime = DateTime(
                                          now.year,
                                          now.month,
                                          now.day,
                                          selectedTime!.hour,
                                          selectedTime!.minute,
                                        );
                                      }

                                      context.read<TaskCubit>().createTask(
                                        taskText,
                                        selectedDateTime,
                                      );

                                      Navigator.pop(context);
                                    }
                                  },
                                  child: const Text("Save"),

                                ),
                                  TextButton(
                                onPressed: () {
                                  Navigator.pop(context);
                                },
                                child: const Text("Cancel"),
                              ),
                              ],
                            ),
                            
                            
                              
                          
                          );
                        },
                      );
                    },
                  );
                },
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: const [
                    Padding(
                      padding: EdgeInsets.symmetric(horizontal: 5.0),
                      child: Icon(
                        Icons.add_circle,
                        size: 40,
                        color: Colors.white,
                      ),
                    ),
                    Text(
                      "Add new task",
                      style: TextStyle(color: Colors.white, fontSize: 30),
                    ),
                    
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
