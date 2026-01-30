import 'package:flutter/material.dart';
import 'in_progress_card.dart';

class InProgressSection extends StatelessWidget {
  const InProgressSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text(
          'In Progress',
          style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 15),
        SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: const [
              InProgressCard(
                title: 'Office Project',
                task: 'Grocery shopping app\ndesign',
                progress: 0.7,
                icon: Icons.work,
                iconColor: Color(0xFFF2A3D7),
                iconBgColor: Color(0xFFFAE1F0),
              ),
              SizedBox(width: 15),
              InProgressCard(
                title: 'Personal Project',
                task: 'Uber Eats redesign\nchallenge',
                progress: 0.5,
                icon: Icons.person,
                iconColor: Color(0xFFF2A3D7),
                iconBgColor: Color(0xFFFAE1F0),
              ),
            ],
          ),
        ),
      ],
    );
  }
}