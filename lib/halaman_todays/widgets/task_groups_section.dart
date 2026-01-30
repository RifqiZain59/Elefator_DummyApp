import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'task_group_item.dart';

class TaskGroupsSection extends StatelessWidget {
  const TaskGroupsSection({super.key});

  @override
  Widget build(BuildContext context) {
    final groups = [
      {
        "title": "Design",
        "taskCount": "8",
        "icon": Icons.palette_rounded,
        "color": const Color(0xFF6C63FF),
      },
      {
        "title": "Development",
        "taskCount": "12",
        "icon": Icons.code_rounded,
        "color": const Color(0xFFFF7043),
      },
      {
        "title": "Research",
        "taskCount": "5",
        "icon": Icons.search_rounded,
        "color": const Color(0xFF26C6DA),
      },
      {
        "title": "Marketing",
        "taskCount": "9",
        "icon": Icons.campaign_rounded,
        "color": const Color(0xFFAB47BC),
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 12),
          child: Text(
            "Task Groups",
            style: GoogleFonts.poppins(
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        SizedBox(
          height: 160,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            padding: const EdgeInsets.symmetric(horizontal: 20),
            itemCount: groups.length,
            itemBuilder: (context, index) {
              final group = groups[index];
              return TaskGroupItem(
                title: group["title"] as String,
                taskCount: group["taskCount"] as String,
                icon: group["icon"] as IconData,
                color: group["color"] as Color,
              );
            },
          ),
        ),
      ],
    );
  }
}
