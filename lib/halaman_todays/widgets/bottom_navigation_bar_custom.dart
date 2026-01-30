import 'package:elefatordummyapp/home/home.dart';
import 'package:flutter/material.dart';

class BottomNavigationBarCustom extends StatelessWidget {
  const BottomNavigationBarCustom({super.key});

  final Color primaryColor = const Color(0xFF6C63FF);
  final Color activeColor = Colors.deepPurple;

  @override
  Widget build(BuildContext context) {
    return BottomAppBar(
      shape: const CircularNotchedRectangle(),
      notchMargin: 8.0,
      color: Colors.white,
      clipBehavior: Clip.antiAlias,
      elevation: 5,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 0.0),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            IconButton(
              icon: const Icon(Icons.home, color: Colors.grey, size: 28),
              onPressed: () {
                Navigator.of(context).pushReplacement(
                  MaterialPageRoute(builder: (context) => const HomePage()),
                );
              },
            ),

            IconButton(
              icon: Icon(
                Icons.calendar_today_outlined,
                color: activeColor,
                size: 28,
              ),
              onPressed: () {},
            ),

            const SizedBox(width: 40),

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
