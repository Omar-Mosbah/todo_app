import 'package:flutter/material.dart';
import 'package:todo_app/models/task.dart';

class HighPriorityTasksWidget extends StatelessWidget {
  HighPriorityTasksWidget({
    super.key,
    required this.tasks,
    required this.onTaskChanged,
  });

  final List<Task> tasks;
  final List<Task> highPriorityTasks = [];
  final Function(bool?, int?) onTaskChanged;
  @override
  Widget build(BuildContext context) {
    highPriorityTasks.addAll(tasks.where((task) => task.isHighPriority));
    return Container(
      padding: const EdgeInsets.only(bottom: 16.0),
      decoration: BoxDecoration(
        color: Color(0xFF282828),
        borderRadius: BorderRadius.circular(8.0),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.only(top:16.0,left: 16.0,bottom: 8.0),
            child: Text(
              'High Priority Tasks',
              style: TextStyle(
                fontSize: 18,
                fontWeight: FontWeight.w400,
                color: Color(0xFF15B86C),
              ),
            ),
          ),
          ...highPriorityTasks.map(
            (task) => SizedBox(
              height: 32,
              child: Row(
                mainAxisAlignment: MainAxisAlignment.start,
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  Checkbox(
                    splashRadius: 20,
                    shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(4),
                    ),
                    activeColor: Color(0xFF15B86C),
                    checkColor: Color(0xFFFFFCFC),
                    value: task.isDone,
                    onChanged: (bool? value) async {
                      await onTaskChanged(value, tasks.indexOf(task));
                    },
                  ),
                  Text(
                    '${task.taskName}',
                    textAlign: TextAlign.start,
                    style: TextStyle(
                      decoration: task.isDone
                          ? TextDecoration.lineThrough
                          : TextDecoration.none,
                      fontSize: 16,
                      color: task.isDone
                          ? Color(0xFFC6C6C6)
                          : Color(0xFFFFFCFC),
                    ),
                    maxLines: 1,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}
