import 'package:elefatordummyapp/halaman_todays/halaman_todays.dart';
import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';

class TaskSummaryCard extends StatelessWidget {
  final Task task;

  const TaskSummaryCard({super.key, required this.task});

  Color _getStatusColor(TaskStatus status) {
    switch (status) {
      case TaskStatus.todo:
        return const Color(0xFF6C63FF); // Ungu
      case TaskStatus.inProgress:
        return const Color(0xFFFF9800); // Oranye
      case TaskStatus.completed:
        return const Color(0xFF4CAF50); // Hijau
      default:
        return Colors.grey;
    }
  }

  Widget _buildStatusBadge(Color color) {
    return Container(
      width: 24,
      height: 24,
      decoration: BoxDecoration(
        color: color.withOpacity(0.1),
        borderRadius: BorderRadius.circular(8),
      ),
      child: Center(
        child: Icon(
          task.category.contains("Design")
              ? Icons.brush_outlined
              : Icons.menu_book,
          size: 16,
          color: color,
        ),
      ),
    );
  }

  Widget _buildStatusLabel(TaskStatus status, Color statusColor) {
    String text = status.toString().split('.').last;
    Color bgColor;

    switch (status) {
      case TaskStatus.todo:
      case TaskStatus.completed:
        bgColor = const Color(0xFFEEE7FF); // Ungu muda
        statusColor = const Color(0xFF6C63FF);
        text = status == TaskStatus.completed ? "Done" : "To-do";
        break;
      case TaskStatus.inProgress:
        bgColor = const Color(0xFFFFF3E0); // Kuning muda untuk In Progress
        statusColor = const Color(0xFFFF9800);
        text = "In Progress";
        break;
      default:
        bgColor = Colors.grey.shade200;
        statusColor = Colors.grey;
    }

    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(8),
      ),
      child: Text(
        text,
        style: GoogleFonts.poppins(
          fontSize: 10,
          fontWeight: FontWeight.w600,
          color: statusColor,
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final statusColor = _getStatusColor(task.status);
    final badgeColor = task.color;

    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.grey.shade200),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      child: Column(
        children: [
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Text(
                  task.category,
                  style: GoogleFonts.poppins(
                    fontSize: 12,
                    color: Colors.grey.shade600,
                  ),
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              const SizedBox(width: 8),
              _buildStatusBadge(badgeColor),
            ],
          ),
          const SizedBox(height: 4),

          Row(
            children: [
              Expanded(
                child: Text(
                  task.title,
                  style: GoogleFonts.poppins(
                    fontSize: 16,
                    fontWeight: FontWeight.bold,
                    color: Colors.black,
                    decoration: task.status == TaskStatus.completed
                        ? TextDecoration.lineThrough
                        : TextDecoration.none,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),

          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Waktu
              Row(
                children: [
                  const Icon(
                    Icons.access_time,
                    size: 16,
                    color: Color(0xFF6C63FF),
                  ),
                  const SizedBox(width: 6),
                  Text(
                    task.time,
                    style: GoogleFonts.poppins(
                      fontSize: 14,
                      fontWeight: FontWeight.w500,
                      color: Colors.black87,
                    ),
                  ),
                ],
              ),

              _buildStatusLabel(task.status, statusColor),
            ],
          ),
        ],
      ),
    );
  }
}
