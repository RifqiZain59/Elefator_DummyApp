import 'package:elefatordummyapp/halaman_todays/widgets/bottom_navigation_bar_custom.dart';
import 'package:elefatordummyapp/halaman_todays/widgets/floating_action_button_custom.dart';
import 'package:elefatordummyapp/halaman_todays/widgets/header_widget.dart';
import 'package:elefatordummyapp/halaman_todays/widgets/task_summary_card.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

enum TaskStatus { all, todo, inProgress, completed }

class Task {
  final String title;
  final String category;
  final String time;
  final TaskStatus status;
  final Color color;

  Task(this.title, this.category, this.time, this.status, this.color);
}

final List<Task> mockTasks = [
  Task(
    "Market Research",
    "Grocery shopping app design",
    "10:00 AM",
    TaskStatus.completed,
    const Color(0xFFE91E63),
  ),
  Task(
    "Competitive Analysis",
    "Grocery shopping app design",
    "12:00 PM",
    TaskStatus.inProgress,
    const Color(0xFFFF9800),
  ),
  Task(
    "Create Low-fidelity Wireframe",
    "Uber Eats redesign challenge",
    "07:00 PM",
    TaskStatus.todo,
    const Color(0xFF6C63FF),
  ),
  Task(
    "How to pitch a Design Sprint",
    "About design sprint",
    "09:00 PM",
    TaskStatus.todo,
    const Color(0xFFFBC02D),
  ),
  Task(
    "Rapat dengan Marketing",
    "Work Project A",
    "11:30 AM",
    TaskStatus.todo,
    const Color(0xFF6C63FF),
  ),
  Task(
    "Perbaiki bug otentikasi",
    "Development Task",
    "01:00 PM",
    TaskStatus.completed,
    const Color(0xFFE91E63),
  ),
  Task(
    "Beli kebutuhan rumah",
    "Personal Shopping",
    "04:00 PM",
    TaskStatus.todo,
    const Color(0xFF6C63FF),
  ),
  Task(
    "Review pitch deck akhir",
    "Executive Summary",
    "05:30 PM",
    TaskStatus.completed,
    const Color(0xFFE91E63),
  ),
];

class TaskApp extends StatelessWidget {
  const TaskApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: "Today's Tasks",
      theme: ThemeData(
        primaryColor: const Color(0xFF6C63FF),
        textTheme: GoogleFonts.poppinsTextTheme(),
        scaffoldBackgroundColor: const Color(0xFFF6F4FE),
      ),
      home: const TodayTasksPage(),
    );
  }
}

class TodayTasksPage extends StatefulWidget {
  const TodayTasksPage({super.key});

  @override
  State<TodayTasksPage> createState() => _TodayTasksPageState();
}

class _TodayTasksPageState extends State<TodayTasksPage>
    with SingleTickerProviderStateMixin {
  late TabController _tabController;
  int _selectedIndex = 0;

  final List<String> tabs = ['All', 'To do', 'In Progress', 'Completed'];

  @override
  void initState() {
    super.initState();
    _tabController = TabController(length: tabs.length, vsync: this);

    _tabController.addListener(() {
      if (_tabController.indexIsChanging ||
          _tabController.index != _selectedIndex) {
        setState(() {
          _selectedIndex = _tabController.index;
        });
      }
    });
  }

  @override
  void dispose() {
    _tabController.dispose();
    super.dispose();
  }

  List<Task> _getFilteredTasks(int index) {
    List<Task> filteredTasks;

    if (index == 0) {
      filteredTasks = mockTasks;
    } else {
      final statusMap = {
        1: TaskStatus.todo,
        2: TaskStatus.inProgress,
        3: TaskStatus.completed,
      };
      final status = statusMap[index];
      filteredTasks = mockTasks.where((task) => task.status == status).toList();
    }

    filteredTasks.sort((a, b) {
      int getStatusOrder(TaskStatus status) {
        switch (status) {
          case TaskStatus.completed:
            return 0;
          case TaskStatus.inProgress:
            return 1;
          case TaskStatus.todo:
            return 2;
          default:
            return 3;
        }
      }

      int orderA = getStatusOrder(a.status);
      int orderB = getStatusOrder(b.status);

      int statusComparison = orderA.compareTo(orderB);
      if (statusComparison != 0) {
        return statusComparison;
      }

      return a.time.compareTo(b.time);
    });

    return filteredTasks;
  }

  Widget _buildTaskListView(int index) {
    final tasks = _getFilteredTasks(index);
    return tasks.isEmpty
        ? Center(
            child: Text(
              "Tidak ada tugas di kategori ini.",
              style: GoogleFonts.poppins(
                color: Colors.grey.shade600,
                fontSize: 16,
              ),
            ),
          )
        : ListView.builder(
            padding: const EdgeInsets.only(top: 0, bottom: 80),
            itemCount: tasks.length,
            itemBuilder: (context, i) {
              return TaskSummaryCard(task: tasks[i]);
            },
          );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Column(
          children: [
            const HeaderWidget(),
            buildDateSelector(),
            const SizedBox(height: 24),
            buildTabBar(),
            const SizedBox(height: 4),
            Expanded(
              child: TabBarView(
                controller: _tabController,
                children: List.generate(
                  tabs.length,
                  (index) => _buildTaskListView(index),
                ),
              ),
            ),
          ],
        ),
      ),
      floatingActionButton: const FloatingActionButtonCustom(),
      floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
      bottomNavigationBar: const BottomNavigationBarCustom(),
    );
  }

  Widget buildDateSelector() {
    return SizedBox(
      height: 90,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 14),
        children: [
          buildDateCard("Mei", "23", "Jum", false),
          buildDateCard("Mei", "24", "Sab", false),
          buildDateCard("Mei", "25", "Min", true),
          buildDateCard("Mei", "26", "Sen", false),
          buildDateCard("Mei", "27", "Sel", false),
        ],
      ),
    );
  }

  Widget buildDateCard(String month, String day, String week, bool selected) {
    return Container(
      width: 80,
      margin: const EdgeInsets.only(top: 4, right: 6, left: 6),
      decoration: BoxDecoration(
        color: selected ? const Color(0xFF6C63FF) : Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.black12.withOpacity(0.08),
            blurRadius: 8,
            spreadRadius: 2,
          ),
        ],
      ),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(
            month,
            style: GoogleFonts.poppins(
              fontSize: 12,
              color: selected ? Colors.white70 : Colors.black54,
            ),
          ),
          const SizedBox(height: 4),
          Text(
            day,
            style: GoogleFonts.poppins(
              fontSize: 20,
              fontWeight: FontWeight.bold,
              color: selected ? Colors.white : Colors.black,
            ),
          ),
          const SizedBox(height: 2),
          Text(
            week,
            style: GoogleFonts.poppins(
              fontSize: 12,
              color: selected ? Colors.white70 : Colors.black45,
            ),
          ),
        ],
      ),
    );
  }

  Widget buildTabBar() {
    const unselectedBgColor = Color(0xFFEEE7FF);
    const primaryColor = Color(0xFF6C63FF);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 20),
      child: TabBar(
        controller: _tabController,
        isScrollable: true,
        tabAlignment: TabAlignment.start,
        labelPadding: EdgeInsets.zero,
        indicator: const BoxDecoration(color: Colors.transparent),
        dividerColor: Colors.transparent,
        labelColor: Colors.white,
        unselectedLabelColor: primaryColor,
        labelStyle: GoogleFonts.poppins(fontWeight: FontWeight.w500),
        onTap: (index) {
          if (index != _selectedIndex) {
            setState(() {
              _selectedIndex = index;
            });
            _tabController.animateTo(index);
          }
        },
        tabs: List.generate(tabs.length, (index) {
          final isSelected = index == _selectedIndex;
          final tabText = tabs[index];

          return Tab(
            child: Container(
              margin: const EdgeInsets.only(right: 12),
              padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 8),
              decoration: BoxDecoration(
                color: isSelected ? primaryColor : unselectedBgColor,
                borderRadius: BorderRadius.circular(12),
                boxShadow: isSelected
                    ? [
                        BoxShadow(
                          color: primaryColor.withOpacity(0.4),
                          blurRadius: 8,
                          offset: const Offset(0, 4),
                        ),
                      ]
                    : [],
              ),
              child: Text(
                tabText,
                style: GoogleFonts.poppins(
                  fontWeight: FontWeight.w500,
                  color: isSelected ? Colors.white : primaryColor,
                ),
              ),
            ),
          );
        }),
      ),
    );
  }
}
