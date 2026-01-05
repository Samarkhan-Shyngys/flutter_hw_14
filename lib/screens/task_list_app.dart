
import 'package:flutter/material.dart';


class TasksListScreen extends StatefulWidget {
  const TasksListScreen({super.key});

  @override
  State<TasksListScreen> createState() => _TasksListScreenState();
}

class _TasksListScreenState extends State<TasksListScreen> {
  // 1) Список данных для отображения
  final List<String> tasks = [
    'Задача 1',
    'Задача 2',
    'Задача 3',
    'Задача 4',
    'Задача 5',
    'Задача 6',
    'Задача 7',
    'Задача 8',
    'Задача 9',
    'Задача 10',
  ];

  final Set<int> selectedIndexes = <int>{};

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Список задач'),
        backgroundColor: Theme.of(context).colorScheme.inversePrimary,
      ),
      body: ListView.separated(
        itemCount: tasks.length,

        separatorBuilder: (context, index) {
          return const Divider(
            height: 1,
            thickness: 1,
            indent: 72,
            endIndent: 16,
          );
        },

        itemBuilder: (context, index) {
          final bool isSelected = selectedIndexes.contains(index);

          return ListTile(
            leading: Icon(
              isSelected
                  ? Icons.check_box
                  : Icons.check_box_outline_blank,
              color: Theme.of(context).colorScheme.primary,
            ),
            title: Text(
              tasks[index],
              style: const TextStyle(
                fontSize: 16,
                fontWeight: FontWeight.w500,
              ),
            ),
            trailing: const Icon(
              Icons.arrow_forward_ios,
              size: 16,
            ),
            onTap: () {
              final bool nextSelected = !isSelected;

              setState(() {
                if (nextSelected) {
                  selectedIndexes.add(index);
                } else {
                  selectedIndexes.remove(index);
                }
              });

              final messenger = ScaffoldMessenger.of(context);
              messenger.hideCurrentSnackBar();
              messenger.showSnackBar(
                SnackBar(
                  content: Text(
                    nextSelected
                        ? 'Выбрана: ${tasks[index]}'
                        : 'Убрано из выбора: ${tasks[index]}',
                  ),
                  duration: const Duration(seconds: 2),
                  behavior: SnackBarBehavior.floating,
                ),
              );

              print(
                nextSelected
                    ? 'Выбрана: ${tasks[index]}'
                    : 'Убрано из выбора: ${tasks[index]}',
              );
            },
          );
        },
      ),
    );
  }
}