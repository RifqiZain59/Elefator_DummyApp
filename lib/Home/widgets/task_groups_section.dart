import 'package:flutter/material.dart';
import 'task_group_item.dart';

class TaskGroupsSection extends StatelessWidget {
  const TaskGroupsSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: const [
        Text(
          'Task Groups',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        SizedBox(height: 15),
        TaskGroupItem(
          title: 'Office Project',
          tasks: 23,
          progress: 0.70,
          icon: Icons.work,
          iconColor: Color(0xFFF2A3D7),
          iconBgColor: Color(0xFFFAE1F0),
        ),
        SizedBox(height: 15),
        TaskGroupItem(
          title: 'Personal Project',
          tasks: 30,
          progress: 0.52,
          icon: Icons.person,
          iconColor: Color(0xFFF0E1F2),
          iconBgColor: Color(0xFFF0E1F2),
        ),
        SizedBox(height: 15),
        TaskGroupItem(
          title: 'Daily Study',
          tasks: 30,
          progress: 0.87,
          icon: Icons.book,
          iconColor: Color(0xFFD7A3F2),
          iconBgColor: Color(0xFFF0E1F2),
        ),
      ],
    );
  }
}