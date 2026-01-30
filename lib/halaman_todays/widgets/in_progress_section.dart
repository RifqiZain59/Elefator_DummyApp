import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import 'in_progress_card.dart';

class InProgressSection extends StatelessWidget {
  const InProgressSection({super.key});

  @override
  Widget build(BuildContext context) {
    final tasks = [
      {"title": "Wireframe Design", "subtitle": "UI/UX Team", "progress": "40"},
      {
        "title": "Prototype Update",
        "subtitle": "Design Sprint",
        "progress": "75",
      },
      {
        "title": "Client Feedback",
        "subtitle": "Review meeting",
        "progress": "60",
      },
    ];

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(horizontal: 20.0, vertical: 12),
          child: Text(
            "In Progress",
            style: GoogleFonts.poppins(
              fontSize: 16,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
        ListView.builder(
          shrinkWrap: true,
          physics: const NeverScrollableScrollPhysics(),
          itemCount: tasks.length,
          padding: const EdgeInsets.symmetric(horizontal: 20),
          itemBuilder: (context, index) {
            final task = tasks[index];
            return InProgressCard(
              title: task["title"]!,
              subtitle: task["subtitle"]!,
              progress: task["progress"]!,
            );
          },
        ),
      ],
    );
  }
}
