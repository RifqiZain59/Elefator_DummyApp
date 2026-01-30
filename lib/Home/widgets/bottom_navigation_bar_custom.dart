import 'package:elefatordummyapp/halaman_todays/halaman_todays.dart';
import 'package:flutter/material.dart';

class BottomNavigationBarCustom extends StatelessWidget {
  const BottomNavigationBarCustom({super.key});

  @override
  Widget build(BuildContext context) {
    return BottomAppBar(
      shape: const AutomaticNotchedShape(
        RoundedRectangleBorder(
          borderRadius: BorderRadius.vertical(top: Radius.circular(25.0)),
        ),
        CircleBorder(),
      ),
      notchMargin: 8.0,
      color: Colors.white,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 0.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            IconButton(
              icon: const Icon(Icons.home, color: Colors.deepPurple, size: 28),
              onPressed: () {
                // Navigasi ke Halaman Utama (jika perlu)
              },
            ),
            IconButton(
              icon: const Icon(
                Icons.calendar_today_outlined,
                color: Colors.grey,
                size: 28,
              ),
              onPressed: () {
                // Navigasi ke halaman TaskApp (memperbaiki error 'TaskApp' not found)
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (context) => const TaskApp()),
                );
              },
            ),
            const SizedBox(width: 60),
            IconButton(
              icon: const Icon(Icons.list_alt, color: Colors.grey, size: 28),
              onPressed: () {},
            ),
            IconButton(
              icon: const Icon(Icons.people_alt, color: Colors.grey, size: 28),
              onPressed: () {},
            ),
          ],
        ),
      ),
    );
  }
}