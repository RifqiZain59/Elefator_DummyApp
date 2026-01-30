import 'package:flutter/material.dart';

class DropdownFieldWidget extends StatelessWidget {
  final String label;
  final String value;
  final IconData icon;

  const DropdownFieldWidget({
    super.key,
    required this.label,
    required this.value,
    required this.icon,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(16),
        boxShadow: [
          BoxShadow(
            color: Colors.grey.withOpacity(0.1),
            spreadRadius: 1,
            blurRadius: 5,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: DropdownButtonFormField<String>(
        decoration: InputDecoration(
          border: InputBorder.none,
          labelText: label,
          labelStyle: const TextStyle(color: Colors.black54),
          icon: Icon(icon, color: const Color(0xFF673AB7)),
        ),
        value: value,
        icon: const Icon(Icons.keyboard_arrow_down, color: Colors.black),
        items: [DropdownMenuItem(value: value, child: Text(value))],
        onChanged: (String? newValue) {},
      ),
    );
  }
}