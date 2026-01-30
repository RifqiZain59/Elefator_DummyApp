import 'package:flutter/material.dart';
import '../halaman_add/halaman_add.dart';
import 'widgets/header_widget.dart';
import 'widgets/task_summary_card.dart';
import 'widgets/in_progress_section.dart';
import 'widgets/task_groups_section.dart';
import 'widgets/bottom_navigation_bar_custom.dart';
import 'widgets/floating_action_button_custom.dart';

class HomePage extends StatelessWidget {
  const HomePage({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: const SafeArea(
        child: SingleChildScrollView(
          child: Padding(
            padding: EdgeInsets.symmetric(horizontal: 20.0, vertical: 40.0),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                HeaderWidget(),
                SizedBox(height: 20),
                TaskSummaryCard(),
                SizedBox(height: 30),
                InProgressSection(),
                SizedBox(height: 30),
                TaskGroupsSection(),
              ],
            ),
          ),
        ),
      ),
      floatingActionButton: const FloatingActionButtonCustom(),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: const BottomNavigationBarCustom(),
    );
  }
}
